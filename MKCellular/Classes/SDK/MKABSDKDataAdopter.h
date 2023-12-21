//
//  MKABSDKDataAdopter.h
//  MKCellular_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKABSDKNormalDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKABSDKDataAdopter : NSObject

+ (NSString *)lorawanRegionString:(mk_ab_loraWanRegion)region;

+ (NSString *)fetchTxPower:(mk_ab_txPower)txPower;

/// 实际值转换为0dBm、4dBm等
/// @param content content
+ (NSString *)fetchTxPowerValueString:(NSString *)content;

+ (NSString *)fetchDataFormatString:(mk_ab_dataFormat)dataType;

+ (NSString *)fetchPHYTypeString:(mk_ab_PHYMode)mode;

/// 过滤的mac列表
/// @param content content
+ (NSArray <NSString *>*)parseFilterMacList:(NSString *)content;

/// 过滤的Adv Name列表
/// @param contentList contentList
+ (NSArray <NSString *>*)parseFilterAdvNameList:(NSArray <NSData *>*)contentList;

/// 过滤的url
/// @param contentList contentList
+ (NSString *)parseFilterUrlContent:(NSArray <NSData *>*)contentList;

/// 将协议中的数值对应到原型中去
/// @param other 协议中的数值
+ (NSString *)parseOtherRelationship:(NSString *)other;

/// 解析Other当前过滤条件列表
/// @param content content
+ (NSArray *)parseOtherFilterConditionList:(NSString *)content;

+ (NSString *)parseOtherRelationshipToCmd:(mk_ab_filterByOther)relationship;

+ (BOOL)isConfirmRawFilterProtocol:(id <mk_ab_BLEFilterRawDataProtocol>)protocol;

+ (NSString *)fetchDeviceModeValue:(mk_ab_deviceMode)deviceMode;

+ (NSArray <NSDictionary *>*)parseTimingModeReportingTimePoint:(NSString *)content;

+ (NSString *)fetchPositioningStrategyCommand:(mk_ab_positioningStrategy)strategy;

+ (NSString *)fetchTimingModeReportingTimePoint:(NSArray <mk_ab_timingModeReportingTimePointProtocol>*)dataList;

+ (NSDictionary *)fetchIndicatorSettings:(NSString *)content;

+ (NSString *)parseIndicatorSettingsCommand:(id <mk_ab_indicatorSettingsProtocol>)protocol;

+ (NSString *)fetchLRPositioningSystemString:(mk_ab_positioningSystem)system;

+ (NSString *)fetchBluetoothFixMechanismString:(mk_ab_bluetoothFixMechanism)priority;


+ (NSString *)fetchAsciiCode:(NSString *)value;
+ (NSString *)fetchConnectModeString:(mk_ab_connectMode)mode;
+ (NSString *)fetchMqttServerQosMode:(mk_ab_mqttServerQosMode)mode;

@end

NS_ASSUME_NONNULL_END
