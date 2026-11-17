//
//  MKABAboutModel.m
//  MKCellular_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABAboutModel.h"

@implementation MKABAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"PS101-M";
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

@end
