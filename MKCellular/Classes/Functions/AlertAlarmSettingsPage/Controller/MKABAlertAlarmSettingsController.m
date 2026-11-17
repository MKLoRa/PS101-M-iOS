//
//  MKABAlertAlarmSettingsController.m
//  MKCellular_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABAlertAlarmSettingsController.h"

#import "MKABAlertAlarmSettingsModel.h"

@implementation MKABAlertAlarmSettingsController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKABAlertAlarmSettingsModel alloc] init];
    }
    return self;
}

@end
