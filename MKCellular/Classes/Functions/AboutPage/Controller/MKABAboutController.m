//
//  MKABAboutController.m
//  MKCellular_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABAboutController.h"

#import "MKMacroDefines.h"

#import "MKABAboutModel.h"

@implementation MKABAboutController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKABAboutModel alloc] init];
    }
    return self;
}

#pragma mark - Subclass Override

- (UIImage *)aboutIconImage {
    return LOADICON(@"MKCellular", @"MKABAboutController", @"ab_aboutIcon.png");
}

- (UIImage *)bottomIconImage {
    return LOADICON(@"MKCellular", @"MKABAboutController", @"ab_aboutBottomIcon.png");
}

@end
