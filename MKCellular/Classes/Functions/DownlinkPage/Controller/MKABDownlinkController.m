//
//  MKABDownlinkController.m
//  MKCellular_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABDownlinkController.h"

#import "MKABInterface.h"
#import "MKABInterface+MKABConfig.h"

@interface MKABDownlinkPageAdapter : NSObject <MKLoRaDownlinkPageProtocol>

@property (nonatomic, assign) NSInteger positioningStrategy;

@end

@implementation MKABDownlinkPageAdapter

- (NSArray<NSString *> *)strategyDataList {
    return @[@"WIFI",@"BLE",@"GPS",@"WIFI+GPS",@"BLE+GPS",@"WIFI+BLE",@"WIFI+BLE+GPS"];
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKABInterface ab_readDownlinkPositioningStrategyWithSucBlock:^(id  _Nonnull returnData) {
        self.positioningStrategy = [returnData[@"result"][@"strategy"] integerValue];
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    [MKABInterface ab_configDownlinkPositioningStrategy:self.positioningStrategy sucBlock:^{
        if (sucBlock) {
            sucBlock();
        }
    } failedBlock:failedBlock];
}

@end

@implementation MKABDownlinkController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKABDownlinkPageAdapter alloc] init];
    }
    return self;
}

@end
