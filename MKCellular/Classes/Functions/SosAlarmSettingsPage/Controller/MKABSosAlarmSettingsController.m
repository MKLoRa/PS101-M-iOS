//
//  MKABSosAlarmSettingsController.m
//  MKCellular_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABSosAlarmSettingsController.h"

#import "MKABSosAlarmSettingsModel.h"

@implementation MKABSosAlarmSettingsController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKABSosAlarmSettingsModel alloc] init];
    }
    return self;
}

@end
