//
//  MKABBleFixController.m
//  MKCellular_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABBleFixController.h"
#import "MKFilterBleFixController.h"
#import "MKABBleFixDataModel.h"

@implementation MKABBleFixController

- (instancetype)init {
    MKABBleFixDataModel *model = [[MKABBleFixDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
