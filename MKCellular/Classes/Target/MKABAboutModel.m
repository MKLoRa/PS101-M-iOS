//
//  MKABAboutModel.m
//  MKCellular_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKABAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"PS101-M";
        self.appVersionLabel = @"APP Version:1.0.2";
        self.firmwareLabel = @"FW Version:V1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKCellular", @"MKABAboutModel", @"ab_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKCellular", @"MKABAboutModel", @"ab_aboutBottomIcon.png");
}

@end
