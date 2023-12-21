//
//  CBPeripheral+MKABAdd.h
//  MKCellular_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <CoreBluetooth/CoreBluetooth.h>

NS_ASSUME_NONNULL_BEGIN

@interface CBPeripheral (MKABAdd)

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ab_manufacturer;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ab_deviceModel;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ab_hardware;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ab_software;

/// R
@property (nonatomic, strong, readonly)CBCharacteristic *ab_firmware;

#pragma mark - custom

/// W/N
@property (nonatomic, strong, readonly)CBCharacteristic *ab_password;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *ab_disconnectType;

/// W/N
@property (nonatomic, strong, readonly)CBCharacteristic *ab_custom;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *ab_storageData;

/// N
@property (nonatomic, strong, readonly)CBCharacteristic *ab_log;

- (void)ab_updateCharacterWithService:(CBService *)service;

- (void)ab_updateCurrentNotifySuccess:(CBCharacteristic *)characteristic;

- (BOOL)ab_connectSuccess;

- (void)ab_setNil;

@end

NS_ASSUME_NONNULL_END
