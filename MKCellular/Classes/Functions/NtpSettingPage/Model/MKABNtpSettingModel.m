//
//  MKABNtpSettingModel.m
//  MKCellular_Example
//
//  Created by aa on 2023/11/6.
//  Copyright © 2023 lovexiaoxia. All rights reserved.
//

#import "MKABNtpSettingModel.h"

#import "MKMacroDefines.h"

#import "MKABInterface.h"
#import "MKABInterface+MKABConfig.h"

@interface MKABNtpSettingModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKABNtpSettingModel

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readNtpUrl]) {
            [self operationFailedBlockWithMsg:@"Read NTP Url Error" block:failedBlock];
            return;
        }
        if (![self readNtpSyncInterval]) {
            [self operationFailedBlockWithMsg:@"Read NTP Sync Interval Error" block:failedBlock];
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
        if (![self configNtpUrl]) {
            [self operationFailedBlockWithMsg:@"Config NTP Url Error" block:failedBlock];
            return;
        }
        if (![self configNtpSyncInterval]) {
            [self operationFailedBlockWithMsg:@"Config NTP Sync Interval Error" block:failedBlock];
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
- (BOOL)readNtpUrl {
    __block BOOL success = NO;
    [MKABInterface ab_readNtpUrlWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.url = returnData[@"result"][@"url"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNtpUrl {
    __block BOOL success = NO;
    [MKABInterface ab_configNtpUrl:self.url sucBlock:^{
        success = YES;
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)readNtpSyncInterval {
    __block BOOL success = NO;
    [MKABInterface ab_readNtpSyncIntervalWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.interval = returnData[@"result"][@"interval"];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

- (BOOL)configNtpSyncInterval {
    __block BOOL success = NO;
    [MKABInterface ab_configNtpSyncInterval:[self.interval integerValue] sucBlock:^{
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
        NSError *error = [[NSError alloc] initWithDomain:@"NTPSettingParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

- (BOOL)validParams {
    if (!self.url || self.url.length > 64) {
        return NO;
    }
    
    if (!ValidStr(self.interval) || [self.interval integerValue] < 0 || [self.interval integerValue] > 720) {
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
        _readQueue = dispatch_queue_create("NTPSettingQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
