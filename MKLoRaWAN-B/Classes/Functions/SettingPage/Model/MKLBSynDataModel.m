//
//  MKLBSynDataModel.m
//  MKLoRaWAN-B
//
//  Created by Trae on 2026/11/23.
//

#import "MKLBSynDataModel.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKLoRaSyncDatabaseManager.h"

#import "MKLBInterface.h"
#import "MKLBInterface+MKLBConfig.h"
#import "MKLBCentralManager.h"

@interface MKLBSynDataModel ()<mk_lb_storageDataDelegate>

@property (nonatomic, copy)void (^receiveHandler)(NSString *content);

@end

@implementation MKLBSynDataModel

#pragma mark - MKLoRaSynDataPageProtocol
- (void)readNumberOfDaysStoredData:(NSInteger)days
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKLBInterface lb_readNumberOfDaysStoredData:days sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)pauseSendLocalData:(BOOL)pause
                  sucBlock:(void (^)(void))sucBlock
               failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKLBInterface lb_pauseSendLocalData:pause sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)clearAllDatasWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKLBInterface lb_clearAllDatasWithSucBlock:sucBlock failedBlock:failedBlock];
}

- (void)startReceiveStorageDataWithHandler:(void (^)(NSString * _Nonnull content))handler {
    self.receiveHandler = handler;
    [[MKLBCentralManager shared] notifyStorageDataData:YES];
    [MKLBCentralManager shared].dataDelegate = self;
}

- (void)stopReceiveStorageData {
    //B 模块原有逻辑在退出页面时不关闭存储通知，这里保持行为一致
    self.receiveHandler = nil;
}

- (void)keepAlive {
    [MKLBInterface lb_readLorawanTimeSyncIntervalWithSucBlock:^(id  _Nonnull returnData) {
    } failedBlock:^(NSError * _Nonnull error) {
    }];
}

- (NSDictionary *)parseSynDataSummary:(NSString *)content {
    NSInteger number = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(8, 2)];
    NSString *totalSum = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(10, 4)];
    return @{
        @"dataNumber": @(number),
        @"totalSum": SafeStr(totalSum),
    };
}

- (NSArray<NSDictionary *> *)parseSynDataContent:(NSString *)content {
    content = [content substringFromIndex:10];
    
    NSInteger index = 0;
    NSMutableArray *dataList = [NSMutableArray array];
    for (NSInteger i = 0; i < content.length; i ++) {
        if (index >= content.length) {
            break;
        }
        NSInteger subLen = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(index, 2)];
        index += 2;
        if (content.length < (index + subLen * 2)) {
            break;
        }
        NSString *subContent = [content substringWithRange:NSMakeRange(index, subLen * 2)];
        NSDictionary *dateDic = [self parseDateString:[subContent substringWithRange:NSMakeRange(0, 14)]];
        NSString *tempMac = [[subContent substringWithRange:NSMakeRange(14, 12)] uppercaseString];
        NSString *macAddress = [NSString stringWithFormat:@"%@:%@:%@:%@:%@:%@",
                                [tempMac substringWithRange:NSMakeRange(10, 2)],
                                [tempMac substringWithRange:NSMakeRange(8, 2)],
                                [tempMac substringWithRange:NSMakeRange(6, 2)],
                                [tempMac substringWithRange:NSMakeRange(4, 2)],
                                [tempMac substringWithRange:NSMakeRange(2, 2)],
                                [tempMac substringWithRange:NSMakeRange(0, 2)]];
        NSNumber *rssi = [MKBLEBaseSDKAdopter signedHexTurnString:[subContent substringWithRange:NSMakeRange(26, 2)]];
        NSString *rawData = [subContent substringFromIndex:28];
        index += subLen * 2;
        NSDictionary *dic = @{
            @"dateDic":dateDic,
            @"macAddress":macAddress,
            @"rssi":rssi,
            @"rawData":rawData,
        };
        [dataList addObject:dic];
    }
    return dataList;
}

- (NSDictionary *)parseDateString:(NSString *)date {
    NSString *year = [MKBLEBaseSDKAdopter getDecimalStringWithHex:date range:NSMakeRange(0, 4)];
    NSString *month = [MKBLEBaseSDKAdopter getDecimalStringWithHex:date range:NSMakeRange(4, 2)];
    if (month.length == 1) {
        month = [@"0" stringByAppendingString:month];
    }
    NSString *day = [MKBLEBaseSDKAdopter getDecimalStringWithHex:date range:NSMakeRange(6, 2)];
    if (day.length == 1) {
        day = [@"0" stringByAppendingString:day];
    }
    NSString *hour = [MKBLEBaseSDKAdopter getDecimalStringWithHex:date range:NSMakeRange(8, 2)];
    if (hour.length == 1) {
        hour = [@"0" stringByAppendingString:hour];
    }
    NSString *min = [MKBLEBaseSDKAdopter getDecimalStringWithHex:date range:NSMakeRange(10, 2)];
    if (min.length == 1) {
        min = [@"0" stringByAppendingString:min];
    }
    NSString *second = [MKBLEBaseSDKAdopter getDecimalStringWithHex:date range:NSMakeRange(12, 2)];
    if (second.length == 1) {
        second = [@"0" stringByAppendingString:second];
    }
    return @{
        @"year":year,
        @"month":month,
        @"day":day,
        @"hour":hour,
        @"minute":min,
        @"second":second,
    };
}

#pragma mark - 本地缓存
- (void)readLocalDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaSyncDatabaseManager readDataListWithDatabaseName:@"LoRaWANBDB" tableName:@"LoRaWANBTable" sucBlock:sucBlock failedBlock:failedBlock];
}

- (BOOL)clearLocalData {
    return [MKLoRaSyncDatabaseManager clearDataTableWithDatabaseName:@"LoRaWANBDB" tableName:@"LoRaWANBTable"];
}

- (void)saveLocalDataList:(NSArray<NSDictionary *> *)dataList
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKLoRaSyncDatabaseManager insertDataList:dataList databaseName:@"LoRaWANBDB" tableName:@"LoRaWANBTable" sucBlock:sucBlock failedBlock:failedBlock];
}

#pragma mark - 页面配置
- (NSString *)synDataPageTitle {
    return @"Local Data Sync";
}

- (NSString *)synDataPageExportFileName {
    return @"LoRaWAN-B Data.txt";
}

- (NSString *)synDataPageDaysKey {
    return @"lb_readRecordDataDayNumKey";
}

- (NSString *)synDataPageTotalSumKey {
    return @"lb_recordDataTotalSumKey";
}

- (BOOL)synDataPageShowMacAddress {
    return YES;
}

- (BOOL)synDataPageShowRSSI {
    return YES;
}

- (BOOL)synDataPageShowDeviceType {
    return NO;
}

- (BOOL)synDataPageExportDetail {
    return YES;
}

- (BOOL)synDataPagePauseOnBack {
    return YES;
}

- (NSString *)synDataPageMacTitle {
    return @"MAC:";
}

- (UIImage *)synDataPageIcon:(MKLoRaSynDataPageIconType)type {
    switch (type) {
        case MKLoRaSynDataPageIconTypeSyncEnable:
            return LOADICON(@"MKLoRaWAN-B", @"MKLBSynDataModel", @"lb_sync_enableIcon.png");
        case MKLoRaSynDataPageIconTypeSyncDisable:
            return LOADICON(@"MKLoRaWAN-B", @"MKLBSynDataModel", @"lb_sync_disableIcon.png");
        case MKLoRaSynDataPageIconTypeDeleteEnable:
            return LOADICON(@"MKLoRaWAN-B", @"MKLBSynDataModel", @"lb_delete_enableIcon.png");
        case MKLoRaSynDataPageIconTypeDeleteDisable:
            return LOADICON(@"MKLoRaWAN-B", @"MKLBSynDataModel", @"lb_delete_disableIcon.png");
        case MKLoRaSynDataPageIconTypeExportEnable:
            return LOADICON(@"MKLoRaWAN-B", @"MKLBSynDataModel", @"lb_export_enableIcon.png");
        case MKLoRaSynDataPageIconTypeExportDisable:
            return LOADICON(@"MKLoRaWAN-B", @"MKLBSynDataModel", @"lb_export_disableIcon.png");
        default:
            return nil;
    }
}

#pragma mark - mk_lb_storageDataDelegate
- (void)mk_lb_receiveStorageData:(NSString *)content {
    if (self.receiveHandler) {
        self.receiveHandler(content);
    }
}

@end
