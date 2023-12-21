//
//  MKABNetworkPageModel.m
//  MKCellular_Example
//
//  Created by aa on 2023/11/1.
//  Copyright © 2023 lovexiaoxia. All rights reserved.
//

#import "MKABNetworkPageModel.h"

#import "MKMacroDefines.h"

#import "MKABInterface.h"
#import "MKABInterface+MKABConfig.h"

@interface MKABNetworkPageModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKABNetworkPageModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readNetworkStatus]) {
            [self operationFailedBlockWithMsg:@"Read Network Status Error" block:failedBlock];
            return;
        }
        if (![self readMQTTStatus]) {
            [self operationFailedBlockWithMsg:@"Read MQTT Status Error" block:failedBlock];
            return;
        }
        if (![self readReconnectInterval]) {
            [self operationFailedBlockWithMsg:@"Read Network Reconnet Interval Error" block:failedBlock];
            return;
        }
        
        
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self validParams]) {
            [self operationFailedBlockWithMsg:@"Opps！Save failed. Please check the input characters and try again." block:failedBlock];
            return;
        }
        if (![self configReconnectInterval]) {
            [self operationFailedBlockWithMsg:@"Config Network Reconnet Interval Error" block:failedBlock];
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

- (BOOL)readNetworkStatus {
    __block BOOL success = NO;
    [MKABInterface ab_readNetworkStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSInteger status = [returnData[@"result"][@"status"] integerValue];
        if (status == 0) {
            self.cellularStatus = @"Connecting";
        }else if (status == 1) {
            self.cellularStatus = @"Connected";
        }else if (status == 2) {
            self.cellularStatus = @"No SIM";
        }
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readMQTTStatus {
    __block BOOL success = NO;
    [MKABInterface ab_readMQTTStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        NSInteger status = [returnData[@"result"][@"status"] integerValue];
        if (status == 0) {
            self.mqttStatus = @"Connecting";
        }else if (status == 1) {
            self.mqttStatus = @"Connected";
        }
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readReconnectInterval {
    __block BOOL success = NO;
    [MKABInterface ab_readNetworkReconnetIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.interval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configReconnectInterval {
    __block BOOL success = NO;
    [MKABInterface ab_configNetworkReconnetInterval:[self.interval integerValue] sucBlock:^{
        success = YES;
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
        NSError *error = [[NSError alloc] initWithDomain:@"motionModeParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!ValidStr(self.interval) || [self.interval integerValue] < 0 || [self.interval integerValue] > 100) {
        return NO;
    }
    
    return YES;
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
        _readQueue = dispatch_queue_create("NetworkQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
