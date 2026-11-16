//
//  MKABFilterByRawDataModel.m
//  MKCellular_Example
//
//  Created by aa on 20236/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABFilterByRawDataModel.h"

#import "MKMacroDefines.h"

#import "MKABInterface.h"

#import "MKFilterByBeaconController.h"
#import "MKFilterByUIDController.h"
#import "MKFilterByURLController.h"
#import "MKFilterByTLMController.h"
#import "MKFilterByBXPButtonController.h"
#import "MKFilterByBXPTagController.h"
#import "MKFilterByPirController.h"
#import "MKFilterByOtherController.h"

#import "MKABFilterByBeaconModel.h"
#import "MKABFilterByBXPButtonModel.h"
#import "MKABFilterByBXPTagModel.h"
#import "MKABFilterByOtherModel.h"
#import "MKABFilterByPirModel.h"
#import "MKABFilterByTLMModel.h"
#import "MKABFilterByUIDModel.h"
#import "MKABFilterByURLModel.h"

@interface MKABFilterByRawDataModel ()

@property (nonatomic, strong) dispatch_queue_t readQueue;

@property (nonatomic, strong) dispatch_semaphore_t semaphore;

@end

@implementation MKABFilterByRawDataModel

#pragma mark - MKABFilterByRawDataProtocol

- (NSString *)pageTitle {
    return @"Filter by Raw Data";
}

/// Cellular 硬件 section2 支持 4 种
- (NSArray<NSNumber *> *)supportedRawDataTypesForSection2 {
    return @[@(mk_filterByRawDataType_BXPButton),
             @(mk_filterByRawDataType_BXPTag),
             @(mk_filterByRawDataType_PIR),
             @(mk_filterByRawDataType_Other)];
}

/// section0（5 种）和 section2（4 种）都走这里
- (void)pushFilterControllerForRawType:(mk_filterByRawDataType)rawType
                          navController:(UINavigationController *)navController {
    switch (rawType) {
        case mk_filterByRawDataType_iBeacon: {
            MKFilterByBeaconController *vc = [[MKFilterByBeaconController alloc] init];
            MKABFilterByBeaconModel *model = [[MKABFilterByBeaconModel alloc] init];
            model.pageType = mk_filterByBeaconPageType_beacon;
            model.pageTitle = @"iBeacon Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_EddystoneUID: {
            MKFilterByUIDController *vc = [[MKFilterByUIDController alloc] init];
            MKABFilterByUIDModel *model = [[MKABFilterByUIDModel alloc] init];
            model.pageTitle = @"Eddystone-UID Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_EddystoneURL: {
            MKFilterByURLController *vc = [[MKFilterByURLController alloc] init];
            MKABFilterByURLModel *model = [[MKABFilterByURLModel alloc] init];
            model.pageTitle = @"Eddystone-URL Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_EddystoneTLM: {
            MKFilterByTLMController *vc = [[MKFilterByTLMController alloc] init];
            MKABFilterByTLMModel *model = [[MKABFilterByTLMModel alloc] init];
            model.pageTitle = @"Eddystone-TLM Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPBeacon: {
            MKFilterByBeaconController *vc = [[MKFilterByBeaconController alloc] init];
            MKABFilterByBeaconModel *model = [[MKABFilterByBeaconModel alloc] init];
            model.pageType = mk_filterByBeaconPageType_bxpBeacon;
            model.pageTitle = @"BXP-iBeacon Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPButton: {
            MKFilterByBXPButtonController *vc = [[MKFilterByBXPButtonController alloc] init];
            MKABFilterByBXPButtonModel *model = [[MKABFilterByBXPButtonModel alloc] init];
            model.pageTitle = @"BXP-Button Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPTag: {
            MKFilterByBXPTagController *vc = [[MKFilterByBXPTagController alloc] init];
            MKABFilterByBXPTagModel *model = [[MKABFilterByBXPTagModel alloc] init];
            model.pageTitle = @"BXP-T&S";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_PIR: {
            MKFilterByPirController *vc = [[MKFilterByPirController alloc] init];
            MKABFilterByPirModel *model = [[MKABFilterByPirModel alloc] init];
            model.pageTitle = @"MK-PIR Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_Other: {
            MKFilterByOtherController *vc = [[MKFilterByOtherController alloc] init];
            MKABFilterByOtherModel *model = [[MKABFilterByOtherModel alloc] init];
            model.pageTitle = @"Other Type Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        default:
            break;
    }
}

#pragma mark - section1: BXP 三个开关

- (void)configBXPDeviceInfoStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKABInterface ab_configFilterByBXPDeviceInfoStatus:isOn sucBlock:^{
        self.bxpDeviceInfo = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)configBXPAccStatus:(BOOL)isOn
                  sucBlock:(void (^)(void))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock {
    [MKABInterface ab_configBXPAccFilterStatus:isOn sucBlock:^{
        self.bxpAcc = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)configBXPTHStatus:(BOOL)isOn
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    [MKABInterface ab_configBXPTHFilterStatus:isOn sucBlock:^{
        self.bxpTH = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

#pragma mark - 读设备

- (void)readDataWithSucBlock:(void (^)(void))sucBlock
                 failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readFilterByRawDataStatus]) {
            [self operationFailedBlockWithMsg:@"Read Data Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface

- (BOOL)readFilterByRawDataStatus {
    __block BOOL success = NO;
    [MKABInterface ab_readFilterTypeStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.iBeacon = [returnData[@"result"][@"iBeacon"] boolValue];
        self.uid = [returnData[@"result"][@"uid"] boolValue];
        self.url = [returnData[@"result"][@"url"] boolValue];
        self.tlm = [returnData[@"result"][@"tlm"] boolValue];
        self.bxpBeacon = [returnData[@"result"][@"bxp_beacon"] boolValue];
        self.bxpDeviceInfo = [returnData[@"result"][@"bxp_deviceInfo"] boolValue];
        self.bxpAcc = [returnData[@"result"][@"bxp_acc"] boolValue];
        self.bxpTH = [returnData[@"result"][@"bxp_th"] boolValue];
        self.bxpButton = [returnData[@"result"][@"bxp_button"] boolValue];
        self.bxpTag = [returnData[@"result"][@"bxp_tag"] boolValue];
        self.pir = [returnData[@"result"][@"pir"] boolValue];
        self.other = [returnData[@"result"][@"other"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"FilterByRawDataParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("FilterByRawDataQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
