//
//  MKLBMulticastGroupModel.h
//  MKLoRaWAN-B_Example
//
//  Created by aa on 2021/1/5.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKLoRaMulticaseGroupPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKLBMulticastGroupModel : NSObject <MKLoRaMulticaseGroupPageProtocol>

@property (nonatomic, assign)BOOL isOn;

@property (nonatomic, copy)NSString *mcAddr;

@property (nonatomic, copy)NSString *mcAppSkey;

@property (nonatomic, copy)NSString *mcNwkSkey;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
