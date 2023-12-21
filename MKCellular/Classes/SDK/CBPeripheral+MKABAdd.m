//
//  CBPeripheral+MKABAdd.m
//  MKCellular_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "CBPeripheral+MKABAdd.h"

#import <objc/runtime.h>

static const char *ab_manufacturerKey = "ab_manufacturerKey";
static const char *ab_deviceModelKey = "ab_deviceModelKey";
static const char *ab_hardwareKey = "ab_hardwareKey";
static const char *ab_softwareKey = "ab_softwareKey";
static const char *ab_firmwareKey = "ab_firmwareKey";

static const char *ab_passwordKey = "ab_passwordKey";
static const char *ab_disconnectTypeKey = "ab_disconnectTypeKey";
static const char *ab_customKey = "ab_customKey";
static const char *ab_storageDataKey = "ab_storageDataKey";
static const char *ab_logKey = "ab_logKey";

static const char *ab_passwordNotifySuccessKey = "ab_passwordNotifySuccessKey";
static const char *ab_disconnectTypeNotifySuccessKey = "ab_disconnectTypeNotifySuccessKey";
static const char *ab_customNotifySuccessKey = "ab_customNotifySuccessKey";

@implementation CBPeripheral (MKABAdd)

- (void)ab_updateCharacterWithService:(CBService *)service {
    NSArray *characteristicList = service.characteristics;
    if ([service.UUID isEqual:[CBUUID UUIDWithString:@"180A"]]) {
        //设备信息
        for (CBCharacteristic *characteristic in characteristicList) {
            if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A24"]]) {
                objc_setAssociatedObject(self, &ab_deviceModelKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A26"]]) {
                objc_setAssociatedObject(self, &ab_firmwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A27"]]) {
                objc_setAssociatedObject(self, &ab_hardwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A28"]]) {
                objc_setAssociatedObject(self, &ab_softwareKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A29"]]) {
                objc_setAssociatedObject(self, &ab_manufacturerKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
        return;
    }
    if ([service.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        //自定义
        for (CBCharacteristic *characteristic in characteristicList) {
            if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
                objc_setAssociatedObject(self, &ab_passwordKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA01"]]) {
                objc_setAssociatedObject(self, &ab_disconnectTypeKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
                objc_setAssociatedObject(self, &ab_customKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [self setNotifyValue:YES forCharacteristic:characteristic];
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA04"]]) {
                objc_setAssociatedObject(self, &ab_storageDataKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }else if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA05"]]) {
                objc_setAssociatedObject(self, &ab_logKey, characteristic, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
        return;
    }
}

- (void)ab_updateCurrentNotifySuccess:(CBCharacteristic *)characteristic {
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        objc_setAssociatedObject(self, &ab_passwordNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA01"]]) {
        objc_setAssociatedObject(self, &ab_disconnectTypeNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
        objc_setAssociatedObject(self, &ab_customNotifySuccessKey, @(YES), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
}

- (BOOL)ab_connectSuccess {
    if (![objc_getAssociatedObject(self, &ab_customNotifySuccessKey) boolValue] || ![objc_getAssociatedObject(self, &ab_passwordNotifySuccessKey) boolValue] || ![objc_getAssociatedObject(self, &ab_disconnectTypeNotifySuccessKey) boolValue]) {
        return NO;
    }
    if (!self.ab_manufacturer || !self.ab_deviceModel || !self.ab_hardware || !self.ab_software || !self.ab_firmware) {
        return NO;
    }
    if (!self.ab_password || !self.ab_disconnectType || !self.ab_custom || !self.ab_log || !self.ab_storageData) {
        return NO;
    }
    return YES;
}

- (void)ab_setNil {
    objc_setAssociatedObject(self, &ab_manufacturerKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_deviceModelKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_hardwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_softwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_firmwareKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    objc_setAssociatedObject(self, &ab_passwordKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_disconnectTypeKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_customKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_storageDataKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_logKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    objc_setAssociatedObject(self, &ab_passwordNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_disconnectTypeNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(self, &ab_customNotifySuccessKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

#pragma mark - getter

- (CBCharacteristic *)ab_manufacturer {
    return objc_getAssociatedObject(self, &ab_manufacturerKey);
}

- (CBCharacteristic *)ab_deviceModel {
    return objc_getAssociatedObject(self, &ab_deviceModelKey);
}

- (CBCharacteristic *)ab_hardware {
    return objc_getAssociatedObject(self, &ab_hardwareKey);
}

- (CBCharacteristic *)ab_software {
    return objc_getAssociatedObject(self, &ab_softwareKey);
}

- (CBCharacteristic *)ab_firmware {
    return objc_getAssociatedObject(self, &ab_firmwareKey);
}

- (CBCharacteristic *)ab_password {
    return objc_getAssociatedObject(self, &ab_passwordKey);
}

- (CBCharacteristic *)ab_disconnectType {
    return objc_getAssociatedObject(self, &ab_disconnectTypeKey);
}

- (CBCharacteristic *)ab_custom {
    return objc_getAssociatedObject(self, &ab_customKey);
}

- (CBCharacteristic *)ab_storageData {
    return objc_getAssociatedObject(self, &ab_storageDataKey);
}

- (CBCharacteristic *)ab_log {
    return objc_getAssociatedObject(self, &ab_logKey);
}

@end
