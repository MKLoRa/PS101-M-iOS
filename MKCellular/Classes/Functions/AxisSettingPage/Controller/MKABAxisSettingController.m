//
//  MKABAxisSettingController.m
//  MKCellular_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABAxisSettingController.h"

#import "MKABAxisSettingDataModel.h"

@implementation MKABAxisSettingController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKABAxisSettingDataModel alloc] init];
    }
    return self;
}

@end
