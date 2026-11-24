//
//  MKLBAboutModel.m
//  MKLoRaWAN-B_Example
//
//  Created by aa on 2026/11/24.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKLBAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKLBAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW003";
        self.appVersionLabel = [@"APP Version:" stringByAppendingString:kAppVersion];
        self.firmwareLabel = @"FW Version:2.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-B", @"MKLBAboutModel", @"lb_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-B", @"MKLBAboutModel", @"lb_aboutBottomIcon.png");
}

@end
