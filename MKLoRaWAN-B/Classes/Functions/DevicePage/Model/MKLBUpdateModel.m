//
//  MKLBUpdateModel.m
//  MKLoRaWAN-B_Example
//
//  Created by aa on 2026/11/24.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKLBUpdateModel.h"

#import "MKLBCentralManager.h"

@implementation MKLBUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKLBCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_lb_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKLBCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKLBCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_lb_centralDeallocNotification" object:nil];
}

@end
