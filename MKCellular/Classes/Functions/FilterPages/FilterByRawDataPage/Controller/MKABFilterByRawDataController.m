//
//  MKABFilterByRawDataController.m
//  MKCellular_Example
//
//  Created by aa on 20236/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABFilterByRawDataController.h"
#import "MKFilterByRawDataController.h"
#import "MKABFilterByRawDataModel.h"

@implementation MKABFilterByRawDataController

- (instancetype)init {
    MKABFilterByRawDataModel *model = [[MKABFilterByRawDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
