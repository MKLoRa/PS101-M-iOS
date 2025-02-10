//
//  MKABTaskAdopter.m
//  MKCellular_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABTaskAdopter.h"

#import <CoreBluetooth/CoreBluetooth.h>

#import "MKBLEBaseSDKAdopter.h"
#import "MKBLEBaseSDKDefines.h"

#import "MKABOperationID.h"
#import "MKABSDKDataAdopter.h"

NSString *const mk_ab_totalNumKey = @"mk_ab_totalNumKey";
NSString *const mk_ab_totalIndexKey = @"mk_ab_totalIndexKey";
NSString *const mk_ab_contentKey = @"mk_ab_contentKey";

@implementation MKABTaskAdopter

+ (NSDictionary *)parseReadDataWithCharacteristic:(CBCharacteristic *)characteristic {
    NSData *readData = characteristic.value;
    NSLog(@"+++++%@-----%@",characteristic.UUID.UUIDString,readData);
    if (readData.length == 0) {
        return @{};
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A24"]]) {
        //产品型号
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"modeID":tempString} operationID:mk_ab_taskReadDeviceModelOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A26"]]) {
        //firmware
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"firmware":tempString} operationID:mk_ab_taskReadFirmwareOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A27"]]) {
        //hardware
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"hardware":tempString} operationID:mk_ab_taskReadHardwareOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A28"]]) {
        //soft ware
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"software":tempString} operationID:mk_ab_taskReadSoftwareOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"2A29"]]) {
        //manufacturerKey
        NSString *tempString = [[NSString alloc] initWithData:readData encoding:NSUTF8StringEncoding];
        return [self dataParserGetDataSuccess:@{@"manufacturer":tempString} operationID:mk_ab_taskReadManufacturerOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA00"]]) {
        //密码相关
        NSString *content = [MKBLEBaseSDKAdopter hexStringFromData:readData];
        NSString *state = @"";
        if (content.length == 10) {
            state = [content substringWithRange:NSMakeRange(8, 2)];
        }
        return [self dataParserGetDataSuccess:@{@"state":state} operationID:mk_ab_connectPasswordOperation];
    }
    if ([characteristic.UUID isEqual:[CBUUID UUIDWithString:@"AA02"]]) {
        return [self parseCustomData:readData];
    }
    return @{};
}

+ (NSDictionary *)parseWriteDataWithCharacteristic:(CBCharacteristic *)characteristic {
    return @{};
}

#pragma mark - 数据解析
+ (NSDictionary *)parseCustomData:(NSData *)readData {
    NSString *readString = [MKBLEBaseSDKAdopter hexStringFromData:readData];
    NSString *headerString = [readString substringWithRange:NSMakeRange(0, 2)];
    if ([headerString isEqualToString:@"ee"]) {
        //分包协议
        return [self parsePacketData:readData];
    }
    if (![headerString isEqualToString:@"ed"]) {
        return @{};
    }
    NSInteger dataLen = [MKBLEBaseSDKAdopter getDecimalWithHex:readString range:NSMakeRange(6, 2)];
    if (readData.length != dataLen + 4) {
        return @{};
    }
    NSString *flag = [readString substringWithRange:NSMakeRange(2, 2)];
    NSString *cmd = [readString substringWithRange:NSMakeRange(4, 2)];
    NSString *content = [readString substringWithRange:NSMakeRange(8, dataLen * 2)];
    //不分包协议
    if ([flag isEqualToString:@"00"]) {
        //读取
        return [self parseCustomReadData:content cmd:cmd data:readData];
    }
    if ([flag isEqualToString:@"01"]) {
        return [self parseCustomConfigData:content cmd:cmd];
    }
    return @{};
}

+ (NSDictionary *)parsePacketData:(NSData *)readData {
    NSString *readString = [MKBLEBaseSDKAdopter hexStringFromData:readData];
    NSString *flag = [readString substringWithRange:NSMakeRange(2, 2)];
    NSString *cmd = [readString substringWithRange:NSMakeRange(4, 2)];
    if ([flag isEqualToString:@"00"]) {
        //读取
        NSString *totalNum = [MKBLEBaseSDKAdopter getDecimalStringWithHex:readString range:NSMakeRange(6, 2)];
        NSString *index = [MKBLEBaseSDKAdopter getDecimalStringWithHex:readString range:NSMakeRange(8, 2)];
        NSInteger len = [MKBLEBaseSDKAdopter getDecimalWithHex:readString range:NSMakeRange(10, 2)];
        if ([index integerValue] >= [totalNum integerValue]) {
            return @{};
        }
        mk_ab_taskOperationID operationID = mk_ab_defaultTaskOperationID;
        
        NSData *subData = [readData subdataWithRange:NSMakeRange(6, len)];
        NSDictionary *resultDic= @{
            mk_ab_totalNumKey:totalNum,
            mk_ab_totalIndexKey:index,
            mk_ab_contentKey:(subData ? subData : [NSData data]),
        };
        if ([cmd isEqualToString:@"58"]) {
            //读取Adv Name过滤规则
            operationID = mk_ab_taskReadFilterAdvNameListOperation;
        }else if ([cmd isEqualToString:@"97"]) {
            //读取服务器登录名字
            operationID = mk_ab_taskReadServerUserNameOperation;
        }else if ([cmd isEqualToString:@"98"]) {
            //读取服务器登录密码
            operationID = mk_ab_taskReadServerPasswordOperation;
        }
        return [self dataParserGetDataSuccess:resultDic operationID:operationID];
    }
    if ([flag isEqualToString:@"01"]) {
        //配置
        mk_ab_taskOperationID operationID = mk_ab_defaultTaskOperationID;
        NSString *content = [readString substringWithRange:NSMakeRange(8, 2)];
        BOOL success = [content isEqualToString:@"01"];
        
        if ([cmd isEqualToString:@"58"]) {
            //配置Adv Name过滤规则
            operationID = mk_ab_taskConfigFilterAdvNameListOperation;
        }else if ([cmd isEqualToString:@"97"]) {
            //配置MQTT服务器用户名
            operationID = mk_ab_taskConfigServerUserNameOperation;
        }else if ([cmd isEqualToString:@"98"]) {
            //配置MQTT服务器密码
            operationID = mk_ab_taskConfigServerPasswordOperation;
        }else if ([cmd isEqualToString:@"a5"]) {
            //配置根证书
            operationID = mk_ab_taskConfigCAFileOperation;
        }else if ([cmd isEqualToString:@"a6"]) {
            //配置客户端证书
            operationID = mk_ab_taskConfigClientCertOperation;
        }else if ([cmd isEqualToString:@"a7"]) {
            //配置客户端秘钥
            operationID = mk_ab_taskConfigClientPrivateKeyOperation;
        }
        
        return [self dataParserGetDataSuccess:@{@"success":@(success)} operationID:operationID];
    }
    return @{};
}

+ (NSDictionary *)parseCustomReadData:(NSString *)content cmd:(NSString *)cmd data:(NSData *)data {
    mk_ab_taskOperationID operationID = mk_ab_defaultTaskOperationID;
    NSDictionary *resultDic = @{};
    
    if ([cmd isEqualToString:@"01"]) {
        
    }else if ([cmd isEqualToString:@"14"]) {
        //读取时区
        resultDic = @{
            @"timeZone":[MKBLEBaseSDKAdopter signedHexTurnString:content],
        };
        operationID = mk_ab_taskReadTimeZoneOperation;
    }else if ([cmd isEqualToString:@"15"]) {
        //读取MAC地址
        NSString *macAddress = [NSString stringWithFormat:@"%@:%@:%@:%@:%@:%@",[content substringWithRange:NSMakeRange(0, 2)],[content substringWithRange:NSMakeRange(2, 2)],[content substringWithRange:NSMakeRange(4, 2)],[content substringWithRange:NSMakeRange(6, 2)],[content substringWithRange:NSMakeRange(8, 2)],[content substringWithRange:NSMakeRange(10, 2)]];
        resultDic = @{@"macAddress":[macAddress uppercaseString]};
        operationID = mk_ab_taskReadMacAddressOperation;
    }else if ([cmd isEqualToString:@"16"]) {
        //读取自检故障原因
//        NSString *status = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"status":content,
        };
        operationID = mk_ab_taskReadSelftestStatusOperation;
    }else if ([cmd isEqualToString:@"17"]) {
        //读取产测状态
        NSString *status = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"status":status,
        };
        operationID = mk_ab_taskReadPCBAStatusOperation;
    }else if ([cmd isEqualToString:@"19"]) {
        //读取电池电压
        resultDic = @{
            @"voltage":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadBatteryVoltageOperation;
    }else if ([cmd isEqualToString:@"1b"]) {
        //读取工作模式
        NSInteger mode = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"mode":[NSString stringWithFormat:@"%ld",mode],
        };
        operationID = mk_ab_taskReadWorkModeOperation;
    }else if ([cmd isEqualToString:@"1c"]) {
        //读取关机信息上报
        BOOL isOn = [content isEqualToString:@"01"];
        resultDic = @{
            @"isOn":@(isOn),
        };
        operationID = mk_ab_taskReadShutdownPayloadStatusOperation;
    }else if ([cmd isEqualToString:@"1d"]) {
        //读取按键关机开关状态
        BOOL isOn = [content isEqualToString:@"01"];
        resultDic = @{
            @"isOn":@(isOn),
        };
        operationID = mk_ab_taskReadOffByButtonOperation;
    }else if ([cmd isEqualToString:@"1e"]) {
        //读取低电触发心跳开关状态
        BOOL isOn = [content isEqualToString:@"01"];
        resultDic = @{
            @"isOn":@(isOn),
        };
        operationID = mk_ab_taskReadLowPowerPayloadStatusOperation;
    }else if ([cmd isEqualToString:@"1f"]) {
        //读取低电百分比
        resultDic = @{
            @"prompt":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadLowPowerPromptOperation;
    }else if ([cmd isEqualToString:@"20"]) {
        //读取设备心跳间隔
        resultDic = @{
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadHeartbeatIntervalOperation;
    }else if ([cmd isEqualToString:@"21"]) {
        //读取三轴唤醒条件
        NSString *threshold = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 2)];
        NSString *duration = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)];
        resultDic = @{
            @"threshold":threshold,
            @"duration":duration,
        };
        operationID = mk_ab_taskReadThreeAxisWakeupConditionsOperation;
    }else if ([cmd isEqualToString:@"22"]) {
        //读取运动检测判断
        NSString *threshold = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 2)];
        NSString *duration = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(2, 2)];
        resultDic = @{
            @"threshold":threshold,
            @"duration":duration,
        };
        operationID = mk_ab_taskReadThreeAxisMotionParametersOperation;
    }else if ([cmd isEqualToString:@"23"]) {
        //读取蜂鸣器声效选择
        resultDic = @{
            @"buzzer":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadBuzzerSoundTypeOperation;
    }else if ([cmd isEqualToString:@"24"]) {
        //读取马达震动强度
        NSInteger value = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(0, content.length)];
        NSString *intensity = @"0";
        if (value >= 10 && value < 50) {
            intensity = @"1";
        }else if (value >= 50 && value < 80) {
            intensity = @"2";
        }else if (value >= 80) {
            intensity = @"3";
        }
        resultDic = @{
            @"intensity":intensity,
        };
        operationID = mk_ab_taskReadVibrationIntensityOperation;
    }else if ([cmd isEqualToString:@"25"]) {
        //读取马达异常状态
        resultDic = @{
            @"state":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadMotorStateOperation;
    }else if ([cmd isEqualToString:@"27"]) {
        //读取指示灯功能
        NSDictionary *indicatorSettings = [MKABSDKDataAdopter fetchIndicatorSettings:content];
        resultDic = @{
            @"indicatorSettings":indicatorSettings,
        };
        operationID = mk_ab_taskReadIndicatorSettingsOperation;
    }else if ([cmd isEqualToString:@"28"]) {
        //充电自动开机开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadAutoPowerOnOperation;
    }else if ([cmd isEqualToString:@"29"]) {
        //读取网络状态
        resultDic = @{
            @"status":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadNetworkStatusOperation;
    }else if ([cmd isEqualToString:@"2a"]) {
        //读取MQTT连接状态
        resultDic = @{
            @"status":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadMQTTStatusOperation;
    }else if ([cmd isEqualToString:@"2b"]) {
        //读取NTP服务器
        NSString *url = @"";
        if (data.length > 4) {
            NSData *urlData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
            url = [[NSString alloc] initWithData:urlData encoding:NSUTF8StringEncoding];
        }
        resultDic = @{
            @"url":(MKValidStr(url) ? url : @""),
        };
        operationID = mk_ab_taskReadNtpUrlOperation;
    }else if ([cmd isEqualToString:@"2c"]) {
        //读取NTP同步时间间隔
        resultDic = @{
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadNtpSyncIntervalOperation;
    }else if ([cmd isEqualToString:@"2d"]) {
        //读取盲区续传开关状态
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadContinuityTransferFunctionStatusOperation;
    }else if ([cmd isEqualToString:@"2f"]) {
        //读取SIM卡 ICCID
        NSData *iccidData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
        NSString *iccid = [[NSString alloc] initWithData:iccidData encoding:NSUTF8StringEncoding];
        resultDic = @{
            @"iccid":(MKValidStr(iccid) ? iccid : @""),
        };
        operationID = mk_ab_taskReadICCIDOperation;
    }else if ([cmd isEqualToString:@"30"]) {
        //读取密码开关
        BOOL need = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"need":@(need)
        };
        operationID = mk_ab_taskReadConnectationNeedPasswordOperation;
    }else if ([cmd isEqualToString:@"31"]) {
        //读取密码
        NSData *passwordData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
        NSString *password = [[NSString alloc] initWithData:passwordData encoding:NSUTF8StringEncoding];
        resultDic = @{
            @"password":(MKValidStr(password) ? password : @""),
        };
        operationID = mk_ab_taskReadPasswordOperation;
    }else if ([cmd isEqualToString:@"32"]) {
        //读取广播超时时长
        resultDic = @{
            @"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadBroadcastTimeoutOperation;
    }else if ([cmd isEqualToString:@"33"]) {
        //读取设备Tx Power
        NSString *txPower = [MKABSDKDataAdopter fetchTxPowerValueString:content];
        resultDic = @{@"txPower":txPower};
        operationID = mk_ab_taskReadTxPowerOperation;
    }else if ([cmd isEqualToString:@"34"]) {
        //读取设备广播名称
        NSData *nameData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
        NSString *deviceName = [[NSString alloc] initWithData:nameData encoding:NSUTF8StringEncoding];
        resultDic = @{
            @"deviceName":(MKValidStr(deviceName) ? deviceName : @""),
        };
        operationID = mk_ab_taskReadDeviceNameOperation;
    }else if ([cmd isEqualToString:@"35"]) {
        //读取广播间隔
        resultDic = @{
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadAdvIntervalOperation;
    }else if ([cmd isEqualToString:@"3f"]) {
        //读取待机模式定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadStandbyModePositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"40"]) {
        //读取定期模式定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadPeriodicModePositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"41"]) {
        //读取定期模式上报间隔
        NSString *interval = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"interval":interval,
        };
        operationID = mk_ab_taskReadPeriodicModeReportIntervalOperation;
    }else if ([cmd isEqualToString:@"42"]) {
        //读取定时模式定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadTimingModePositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"43"]) {
        //读取定时模式时间点
        NSArray *list = [MKABSDKDataAdopter parseTimingModeReportingTimePoint:content];
        
        resultDic = @{
            @"pointList":list,
        };
        operationID = mk_ab_taskReadTimingModeReportingTimePointOperation;
    }else if ([cmd isEqualToString:@"44"]) {
        //读取运动模式事件
        NSString *binaryHex = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(0, content.length)]];
        
        BOOL notifyEventOnStart = [[binaryHex substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
        BOOL fixOnStart = [[binaryHex substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
        BOOL notifyEventInTrip = [[binaryHex substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
        BOOL fixInTrip = [[binaryHex substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
        BOOL notifyEventOnEnd = [[binaryHex substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
        BOOL fixOnEnd = [[binaryHex substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
        BOOL fixOnStationaryState = [[binaryHex substringWithRange:NSMakeRange(1, 1)] isEqualToString:@"1"];
        resultDic = @{
            @"notifyEventOnStart":@(notifyEventOnStart),
            @"fixOnStart":@(fixOnStart),
            @"notifyEventInTrip":@(notifyEventInTrip),
            @"fixInTrip":@(fixInTrip),
            @"notifyEventOnEnd":@(notifyEventOnEnd),
            @"fixOnEnd":@(fixOnEnd),
            @"fixOnStationaryState":@(fixOnStationaryState),
        };
        operationID = mk_ab_taskReadMotionModeEventsOperation;
    }else if ([cmd isEqualToString:@"46"]) {
        //读取运动开始定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadMotionModePosStrategyOnStartOperation;
    }else if ([cmd isEqualToString:@"47"]) {
        //读取运动中定位间隔
        NSString *interval = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"interval":interval,
        };
        operationID = mk_ab_taskReadMotionModeReportIntervalInTripOperation;
    }else if ([cmd isEqualToString:@"48"]) {
        //读取运动中定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadMotionModePosStrategyInTripOperation;
    }else if ([cmd isEqualToString:@"49"]) {
        //读取运动结束判断时间
        NSString *time = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"time":time,
        };
        operationID = mk_ab_taskReadMotionModeTripEndTimeoutOperation;
    }else if ([cmd isEqualToString:@"4a"]) {
        //读取运动结束判断时间
        NSString *number = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"number":number,
        };
        operationID = mk_ab_taskReadMotionModeNumberOfFixOnEndOperation;
    }else if ([cmd isEqualToString:@"4b"]) {
        //读取运动结束定位间隔
        resultDic = @{
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadMotionModeReportIntervalOnEndOperation;
    }else if ([cmd isEqualToString:@"4c"]) {
        //读取运动结束定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadMotionModePosStrategyOnEndOperation;
    }else if ([cmd isEqualToString:@"4d"]) {
        //读取静止状态下的定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadMotionModePosStrategyOnStationaryOperation;
    }else if ([cmd isEqualToString:@"4e"]) {
        //读取静止状态下的定位间隔
        resultDic = @{
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadMotionModeReportIntervalOnStationaryOperation;
    }else if ([cmd isEqualToString:@"50"]) {
        //读取蓝牙扫描phy选择
        NSString *phyType = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{@"phyType":phyType};
        operationID = mk_ab_taskReadScanningPHYTypeOperation;
    }else if ([cmd isEqualToString:@"51"]) {
        //读取RSSI过滤规则
        resultDic = @{
            @"rssi":[NSString stringWithFormat:@"%ld",(long)[[MKBLEBaseSDKAdopter signedHexTurnString:content] integerValue]],
        };
        operationID = mk_ab_taskReadRssiFilterValueOperation;
    }else if ([cmd isEqualToString:@"52"]) {
        //读取广播内容过滤逻辑
        resultDic = @{
            @"relationship":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadFilterRelationshipOperation;
    }else if ([cmd isEqualToString:@"53"]) {
        //读取精准过滤MAC开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByMacPreciseMatchOperation;
    }else if ([cmd isEqualToString:@"54"]) {
        //读取反向过滤MAC开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByMacReverseFilterOperation;
    }else if ([cmd isEqualToString:@"55"]) {
        //读取MAC过滤列表
        NSArray *macList = [MKABSDKDataAdopter parseFilterMacList:content];
        resultDic = @{
            @"macList":(MKValidArray(macList) ? macList : @[]),
        };
        operationID = mk_ab_taskReadFilterMACAddressListOperation;
    }else if ([cmd isEqualToString:@"56"]) {
        //读取精准过滤Adv Name开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByAdvNamePreciseMatchOperation;
    }else if ([cmd isEqualToString:@"57"]) {
        //读取反向过滤Adv Name开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByAdvNameReverseFilterOperation;
    }else if ([cmd isEqualToString:@"59"]) {
        //读取过滤设备类型开关
        BOOL iBeacon = ([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]);
        BOOL uid = ([[content substringWithRange:NSMakeRange(2, 2)] isEqualToString:@"01"]);
        BOOL url = ([[content substringWithRange:NSMakeRange(4, 2)] isEqualToString:@"01"]);
        BOOL tlm = ([[content substringWithRange:NSMakeRange(6, 2)] isEqualToString:@"01"]);
        BOOL bxp_beacon = ([[content substringWithRange:NSMakeRange(8, 2)] isEqualToString:@"01"]);
        BOOL bxp_deviceInfo = ([[content substringWithRange:NSMakeRange(10, 2)] isEqualToString:@"01"]);
        BOOL bxp_acc = ([[content substringWithRange:NSMakeRange(12, 2)] isEqualToString:@"01"]);
        BOOL bxp_th = ([[content substringWithRange:NSMakeRange(14, 2)] isEqualToString:@"01"]);
        BOOL bxp_button = ([[content substringWithRange:NSMakeRange(16, 2)] isEqualToString:@"01"]);
        BOOL bxp_tag = ([[content substringWithRange:NSMakeRange(18, 2)] isEqualToString:@"01"]);
        BOOL pir = ([[content substringWithRange:NSMakeRange(20, 2)] isEqualToString:@"01"]);
        BOOL other = ([[content substringWithRange:NSMakeRange(22, 2)] isEqualToString:@"01"]);
        resultDic = @{
            @"iBeacon":@(iBeacon),
            @"uid":@(uid),
            @"url":@(url),
            @"tlm":@(tlm),
            @"bxp_beacon":@(bxp_beacon),
            @"bxp_deviceInfo":@(bxp_deviceInfo),
            @"bxp_acc":@(bxp_acc),
            @"bxp_th":@(bxp_th),
            @"bxp_button":@(bxp_button),
            @"bxp_tag":@(bxp_tag),
            @"pir":@(pir),
            @"other":@(other)
        };
        operationID = mk_ab_taskReadFilterTypeStatusOperation;
    }else if ([cmd isEqualToString:@"5a"]) {
        //读取iBeacon类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"5b"]) {
        //读取iBeacon类型过滤的Major范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_ab_taskReadFilterByBeaconMajorRangeOperation;
    }else if ([cmd isEqualToString:@"5c"]) {
        //读取iBeacon类型过滤的Minor范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_ab_taskReadFilterByBeaconMinorRangeOperation;
    }else if ([cmd isEqualToString:@"5d"]) {
        //读取iBeacon类型过滤的UUID
        resultDic = @{
            @"uuid":content,
        };
        operationID = mk_ab_taskReadFilterByBeaconUUIDOperation;
    }else if ([cmd isEqualToString:@"5e"]) {
        //读取UID类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByUIDStatusOperation;
    }else if ([cmd isEqualToString:@"5f"]) {
        //读取UID类型过滤的Namespace ID
        resultDic = @{
            @"namespaceID":content,
        };
        operationID = mk_ab_taskReadFilterByUIDNamespaceIDOperation;
    }else if ([cmd isEqualToString:@"60"]) {
        //读取UID类型过滤的Instance ID
        resultDic = @{
            @"instanceID":content,
        };
        operationID = mk_ab_taskReadFilterByUIDInstanceIDOperation;
    }else if ([cmd isEqualToString:@"61"]) {
        //读取URL类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByURLStatusOperation;
    }else if ([cmd isEqualToString:@"62"]) {
        //读取URL类型过滤内容
        NSString *url = @"";
        if (content.length > 0) {
            NSData *urlData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
            url = [[NSString alloc] initWithData:urlData encoding:NSUTF8StringEncoding];
        }
        resultDic = @{
            @"url":(MKValidStr(url) ? url : @""),
        };
        operationID = mk_ab_taskReadFilterByURLContentOperation;
    }else if ([cmd isEqualToString:@"63"]) {
        //读取TLM类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByTLMStatusOperation;
    }else if ([cmd isEqualToString:@"64"]) {
        //读取TLM过滤数据类型
        NSString *version = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"version":version
        };
        operationID = mk_ab_taskReadFilterByTLMVersionOperation;
    }else if ([cmd isEqualToString:@"65"]) {
        //读取BXP-iBeacon类型过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByBXPBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"66"]) {
        //读取BXP-iBeacon类型过滤的Major范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_ab_taskReadFilterByBXPBeaconMajorRangeOperation;
    }else if ([cmd isEqualToString:@"67"]) {
        //读取iBeacon类型过滤的Minor范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_ab_taskReadFilterByBXPBeaconMinorRangeOperation;
    }else if ([cmd isEqualToString:@"68"]) {
        //读取iBeacon类型过滤的UUID
        resultDic = @{
            @"uuid":content,
        };
        operationID = mk_ab_taskReadFilterByBXPBeaconUUIDOperation;
    }else if ([cmd isEqualToString:@"6c"]) {
        //读取BXP-Button过滤条件开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadBXPButtonFilterStatusOperation;
    }else if ([cmd isEqualToString:@"6d"]) {
        //读取BXP-Button报警过滤开关
        BOOL singlePresse = ([[content substringWithRange:NSMakeRange(0, 2)] isEqualToString:@"01"]);
        BOOL doublePresse = ([[content substringWithRange:NSMakeRange(2, 2)] isEqualToString:@"01"]);
        BOOL longPresse = ([[content substringWithRange:NSMakeRange(4, 2)] isEqualToString:@"01"]);
        BOOL abnormal = ([[content substringWithRange:NSMakeRange(6, 2)] isEqualToString:@"01"]);
        resultDic = @{
            @"singlePresse":@(singlePresse),
            @"doublePresse":@(doublePresse),
            @"longPresse":@(longPresse),
            @"abnormal":@(abnormal),
        };
        operationID = mk_ab_taskReadBXPButtonAlarmFilterStatusOperation;
    }else if ([cmd isEqualToString:@"6e"]) {
        //读取BXP-TagID类型开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByBXPTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"6f"]) {
        //读取BXP-TagID类型精准过滤tagID开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadPreciseMatchTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"70"]) {
        //读取读取BXP-TagID类型反向过滤tagID开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadReverseFilterTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"71"]) {
        //读取BXP-TagID过滤规则
        NSArray *tagIDList = [MKABSDKDataAdopter parseFilterMacList:content];
        resultDic = @{
            @"tagIDList":(MKValidArray(tagIDList) ? tagIDList : @[]),
        };
        operationID = mk_ab_taskReadFilterBXPTagIDListOperation;
    }else if ([cmd isEqualToString:@"72"]) {
        //读取PIR过滤开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByPirStatusOperation;
    }else if ([cmd isEqualToString:@"73"]) {
        //读取PIR设备过滤sensor_detection_status
        NSString *status = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"status":status,
        };
        operationID = mk_ab_taskReadFilterByPirDetectionStatusOperation;
    }else if ([cmd isEqualToString:@"74"]) {
        //读取PIR设备过滤sensor_sensitivity
        NSString *sensitivity = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"sensitivity":sensitivity,
        };
        operationID = mk_ab_taskReadFilterByPirSensorSensitivityOperation;
    }else if ([cmd isEqualToString:@"75"]) {
        //读取PIR设备过滤door_status
        NSString *status = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"status":status,
        };
        operationID = mk_ab_taskReadFilterByPirDoorStatusOperation;
    }else if ([cmd isEqualToString:@"76"]) {
        //读取PIR设备过滤delay_response_status
        NSString *status = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"status":status,
        };
        operationID = mk_ab_taskReadFilterByPirDelayResponseStatusOperation;
    }else if ([cmd isEqualToString:@"77"]) {
        //读取PIR设备Major过滤范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_ab_taskReadFilterByPirMajorRangeOperation;
    }else if ([cmd isEqualToString:@"78"]) {
        //读取PIR设备Minor过滤范围
        NSString *minValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, 4)];
        NSString *maxValue = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(4, 4)];
        resultDic = @{
            @"maxValue":maxValue,
            @"minValue":minValue,
        };
        operationID = mk_ab_taskReadFilterByPirMinorRangeOperation;
    }else if ([cmd isEqualToString:@"79"]) {
        //读取Other过滤条件开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{
            @"isOn":@(isOn)
        };
        operationID = mk_ab_taskReadFilterByOtherStatusOperation;
    }else if ([cmd isEqualToString:@"7a"]) {
        //读取Other过滤条件的逻辑关系
        NSString *relationship = [MKABSDKDataAdopter parseOtherRelationship:content];
        resultDic = @{
            @"relationship":relationship,
        };
        operationID = mk_ab_taskReadFilterByOtherRelationshipOperation;
    }else if ([cmd isEqualToString:@"7f"]) {
        //读取WIFI RSSI过滤规则
        resultDic = @{
            @"rssi":[NSString stringWithFormat:@"%ld",(long)[[MKBLEBaseSDKAdopter signedHexTurnString:content] integerValue]],
        };
        operationID = mk_ab_taskReadWifiRssiFilterOperation;
    }else if ([cmd isEqualToString:@"7b"]) {
        //读取Other的过滤条件列表
        NSArray *conditionList = [MKABSDKDataAdopter parseOtherFilterConditionList:content];
        resultDic = @{
            @"conditionList":conditionList,
        };
        operationID = mk_ab_taskReadFilterByOtherConditionsOperation;
    }else if ([cmd isEqualToString:@"80"]) {
        //读取WIFI定位机制
        resultDic = @{
            @"mechanism":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadWifiFixMechanismOperation;
    }else if ([cmd isEqualToString:@"81"]) {
        //读取WIFI定位超时时间
        resultDic = @{
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadWifiPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"82"]) {
        //读取WIFI定位成功BSSID数量
        resultDic = @{
            @"number":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadWifiNumberOfBSSIDOperation;
    }else if ([cmd isEqualToString:@"83"]) {
        //读取蓝牙定位机制选择
        resultDic = @{
            @"priority":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadBluetoothFixMechanismOperation;
    }else if ([cmd isEqualToString:@"84"]) {
        //读取蓝牙定位超时时间
        resultDic = @{
            @"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadBlePositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"85"]) {
        //读取蓝牙定位MAC数量
        resultDic = @{
            @"number":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadBlePositioningNumberOfMacOperation;
    }else if ([cmd isEqualToString:@"86"]) {
        //读取GPS定位超时时间(L76C)
        resultDic = @{
            @"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadLCPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"87"]) {
        //读取GPS定位超时时间(L76C)
        resultDic = @{
            @"pdop":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadLCPDOPOperation;
    }else if ([cmd isEqualToString:@"88"]) {
        //读取APN Username
        NSData *usernameData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
        NSString *username = [[NSString alloc] initWithData:usernameData encoding:NSUTF8StringEncoding];
        resultDic = @{
            @"username":username,
        };
        operationID = mk_ab_taskReadNetworkApnUsernameOperation;
    }else if ([cmd isEqualToString:@"89"]) {
        //读取APN Password
        NSData *psdData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
        NSString *password = [[NSString alloc] initWithData:psdData encoding:NSUTF8StringEncoding];
        resultDic = @{
            @"password":password,
        };
        operationID = mk_ab_taskReadNetworkApnPasswordOperation;
    }else if ([cmd isEqualToString:@"90"]) {
        //读取APN
        NSData *apnData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
        NSString *apn = [[NSString alloc] initWithData:apnData encoding:NSUTF8StringEncoding];
        resultDic = @{
            @"apn":apn,
        };
        operationID = mk_ab_taskReadNetworkApnOperation;
    }else if ([cmd isEqualToString:@"91"]) {
        //读取网络制式
        resultDic = @{
            @"priority":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadNetworkPriorityOperation;
    }else if ([cmd isEqualToString:@"92"]) {
        //读取网络数据格式
        resultDic = @{
            @"formatter":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadNetworkFormatterOperation;
    }else if ([cmd isEqualToString:@"93"]) {
        //读取网络重连间隔
        resultDic = @{
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadNetworkReconnetIntervalOperation;
    }else if ([cmd isEqualToString:@"94"]) {
        //读取IMEI
        NSData *imeiData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
        NSString *imei = [[NSString alloc] initWithData:imeiData encoding:NSUTF8StringEncoding];
        resultDic = @{
            @"imei":imei,
        };
        operationID = mk_ab_taskReadIMEIOperation;
    }else if ([cmd isEqualToString:@"95"]) {
        //读取MQTT服务器域名
        NSString *host = @"";
        if (data.length > 4) {
            NSData *hostData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
            host = [[NSString alloc] initWithData:hostData encoding:NSUTF8StringEncoding];
        }
        resultDic = @{
            @"host":(MKValidStr(host) ? host : @""),
        };
        operationID = mk_ab_taskReadServerHostOperation;
    }else if ([cmd isEqualToString:@"96"]) {
        //读取MQTT服务器端口
        NSString *port = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{@"port":port};
        operationID = mk_ab_taskReadServerPortOperation;
    }else if ([cmd isEqualToString:@"99"]) {
        //读取MQTT Clean Session
        BOOL clean = ([content isEqualToString:@"01"]);
        resultDic = @{@"clean":@(clean)};
        operationID = mk_ab_taskReadServerCleanSessionOperation;
    }else if ([cmd isEqualToString:@"9a"]) {
        //读取ClientID
        NSString *clientID = @"";
        if (data.length > 4) {
            NSData *clientIDData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
            clientID = [[NSString alloc] initWithData:clientIDData encoding:NSUTF8StringEncoding];
        }
        resultDic = @{
            @"clientID":(MKValidStr(clientID) ? clientID : @""),
        };
        operationID = mk_ab_taskReadClientIDOperation;
    }else if ([cmd isEqualToString:@"9b"]) {
        //读取MQTT KeepAlive
        NSString *keepAlive = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{@"keepAlive":keepAlive};
        operationID = mk_ab_taskReadServerKeepAliveOperation;
    }else if ([cmd isEqualToString:@"9c"]) {
        //读取MQTT Qos
        NSString *qos = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{@"qos":qos};
        operationID = mk_ab_taskReadServerQosOperation;
    }else if ([cmd isEqualToString:@"9d"]) {
        //读取Subscribe topic
        NSString *topic = @"";
        if (data.length > 4) {
            NSData *topicData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
            topic = [[NSString alloc] initWithData:topicData encoding:NSUTF8StringEncoding];
        }
        resultDic = @{
            @"topic":(MKValidStr(topic) ? topic : @""),
        };
        operationID = mk_ab_taskReadSubscibeTopicOperation;
    }else if ([cmd isEqualToString:@"9e"]) {
        //读取Publish topic
        NSString *topic = @"";
        if (data.length > 4) {
            NSData *topicData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
            topic = [[NSString alloc] initWithData:topicData encoding:NSUTF8StringEncoding];
        }
        resultDic = @{
            @"topic":(MKValidStr(topic) ? topic : @""),
        };
        operationID = mk_ab_taskReadPublishTopicOperation;
    }else if ([cmd isEqualToString:@"9f"]) {
        //读取LWT 开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{@"isOn":@(isOn)};
        operationID = mk_ab_taskReadLWTStatusOperation;
    }else if ([cmd isEqualToString:@"a0"]) {
        //读取LWT Qos
        NSString *qos = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{@"qos":qos};
        operationID = mk_ab_taskReadLWTQosOperation;
    }else if ([cmd isEqualToString:@"a1"]) {
        //读取LWT Retain
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{@"isOn":@(isOn)};
        operationID = mk_ab_taskReadLWTRetainOperation;
    }else if ([cmd isEqualToString:@"a2"]) {
        //读取LWT topic
        NSString *topic = @"";
        if (data.length > 4) {
            NSData *topicData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
            topic = [[NSString alloc] initWithData:topicData encoding:NSUTF8StringEncoding];
        }
        resultDic = @{
            @"topic":(MKValidStr(topic) ? topic : @""),
        };
        operationID = mk_ab_taskReadLWTTopicOperation;
    }else if ([cmd isEqualToString:@"a3"]) {
        //读取LWT payload
        NSString *payload = @"";
        if (data.length > 4) {
            NSData *payloadData = [data subdataWithRange:NSMakeRange(4, data.length - 4)];
            payload = [[NSString alloc] initWithData:payloadData encoding:NSUTF8StringEncoding];
        }
        resultDic = @{
            @"payload":(MKValidStr(payload) ? payload : @""),
        };
        operationID = mk_ab_taskReadLWTPayloadOperation;
    }else if ([cmd isEqualToString:@"a4"]) {
        //读取MTQQ服务器通信加密方式
        NSString *mode = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{@"mode":mode};
        operationID = mk_ab_taskReadConnectModeOperation;
    }else if ([cmd isEqualToString:@"b0"]) {
        //读取下行请求定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadDownlinkPositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"b1"]) {
        //读取闲置功能使能
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        BOOL detection = ([[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"]);
        BOOL start = ([[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"]);
        BOOL end = ([[binary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"]);
        resultDic = @{
            @"detection":@(detection),
            @"start":@(start),
            @"end":@(end)
        };
        operationID = mk_ab_taskReadManDownDetectionOperation;
    }else if ([cmd isEqualToString:@"b2"]) {
        //读取下行请求定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadManDownPositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"b3"]) {
        //读取ManDown检测超时时间
        resultDic = @{
            @"timeout":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadManDownDetectionTimeoutOperation;
    }else if ([cmd isEqualToString:@"b4"]) {
        //读取ManDown定位数据上报间隔
        resultDic = @{
            @"interval":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadManDownReportIntervalOperation;
    }else if ([cmd isEqualToString:@"b5"]) {
        //读取报警类型选择
        resultDic = @{
            @"type":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadAlarmTypeOperation;
    }else if ([cmd isEqualToString:@"b6"]) {
        //读取退出报警按键时长
        resultDic = @{
            @"time":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadExitAlarmTypeTimeOperation;
    }else if ([cmd isEqualToString:@"b7"]) {
        //读取Alert报警触发按键模式
        resultDic = @{
            @"mode":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadAlertAlarmTriggerModeOperation;
    }else if ([cmd isEqualToString:@"b8"]) {
        //读取Alert报警定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadAlertAlarmPositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"b9"]) {
        //读取Alert报警事件通知
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        BOOL start = ([[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"]);
        BOOL end = ([[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"]);
        resultDic = @{
            @"start":@(start),
            @"end":@(end)
        };
        operationID = mk_ab_taskReadAlertAlarmNotifyStatusOperation;
    }else if ([cmd isEqualToString:@"ba"]) {
        //读取SOS报警触发按键模式
        resultDic = @{
            @"mode":[MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)],
        };
        operationID = mk_ab_taskReadSosAlarmTriggerModeOperation;
    }else if ([cmd isEqualToString:@"bb"]) {
        //读取SOS报警定位策略
        NSString *strategy = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"strategy":strategy,
        };
        operationID = mk_ab_taskReadSosAlarmPositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"bc"]) {
        //读取SOS报警数据上报时间间隔
        NSString *interval = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"interval":interval,
        };
        operationID = mk_ab_taskReadSosAlarmReportIntervalOperation;
    }else if ([cmd isEqualToString:@"bd"]) {
        //读取SOS报警事件通知
        NSString *binary = [MKBLEBaseSDKAdopter binaryByhex:content];
        BOOL start = ([[binary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"]);
        BOOL end = ([[binary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"]);
        resultDic = @{
            @"start":@(start),
            @"end":@(end)
        };
        operationID = mk_ab_taskReadSosAlarmNotifyStatusOperation;
    }else if ([cmd isEqualToString:@"be"]) {
        //读取三轴数据上报间隔
        NSString *interval = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(0, content.length)];
        resultDic = @{
            @"interval":interval,
        };
        operationID = mk_ab_taskReadAxisDataReportIntervalOperation;
    }else if ([cmd isEqualToString:@"bf"]) {
        //读取三轴数据上报开关
        BOOL isOn = ([content isEqualToString:@"01"]);
        resultDic = @{@"isOn":@(isOn)};
        operationID = mk_ab_taskReadAxisDataReportStatusOperation;
    }
    
    return [self dataParserGetDataSuccess:resultDic operationID:operationID];
}

+ (NSDictionary *)parseCustomConfigData:(NSString *)content cmd:(NSString *)cmd {
    mk_ab_taskOperationID operationID = mk_ab_defaultTaskOperationID;
    BOOL success = [content isEqualToString:@"01"];
    
    if ([cmd isEqualToString:@"01"]) {
        //
    }else if ([cmd isEqualToString:@"10"]) {
        //关机
        operationID = mk_ab_taskPowerOffOperation;
    }else if ([cmd isEqualToString:@"11"]) {
        //配置LoRaWAN 入网
        operationID = mk_ab_taskRestartDeviceOperation;
    }else if ([cmd isEqualToString:@"12"]) {
        //恢复出厂设置
        operationID = mk_ab_taskFactoryResetOperation;
    }else if ([cmd isEqualToString:@"13"]) {
        //配置时间戳
        operationID = mk_ab_taskConfigDeviceTimeOperation;
    }else if ([cmd isEqualToString:@"14"]) {
        //配置时区
        operationID = mk_ab_taskConfigTimeZoneOperation;
    }else if ([cmd isEqualToString:@"1b"]) {
        //配置工作模式
        operationID = mk_ab_taskConfigWorkModeOperation;
    }else if ([cmd isEqualToString:@"1c"]) {
        //配置关机信息上报状态
        operationID = mk_ab_taskConfigShutdownPayloadStatusOperation;
    }else if ([cmd isEqualToString:@"1d"]) {
        //配置按键关机开关状态
        operationID = mk_ab_taskConfigOFFByButtonOperation;
    }else if ([cmd isEqualToString:@"1e"]) {
        //配置低电触发心跳开关状态
        operationID = mk_ab_taskConfigLowPowerPayloadStatusOperation;
    }else if ([cmd isEqualToString:@"1f"]) {
        //配置低电百分比
        operationID = mk_ab_taskConfigLowPowerPromptOperation;
    }else if ([cmd isEqualToString:@"20"]) {
        //配置设备心跳间隔
        operationID = mk_ab_taskConfigHeartbeatIntervalOperation;
    }else if ([cmd isEqualToString:@"21"]) {
        //配置三轴唤醒条件
        operationID = mk_ab_taskConfigThreeAxisWakeupConditionsOperation;
    }else if ([cmd isEqualToString:@"22"]) {
        //配置运动检测判断
        operationID = mk_ab_taskConfigThreeAxisMotionParametersOperation;
    }else if ([cmd isEqualToString:@"23"]) {
        //配置蜂鸣器声效选择
        operationID = mk_ab_taskConfigBuzzerSoundTypeOperation;
    }else if ([cmd isEqualToString:@"24"]) {
        //配置马达震动强度
        operationID = mk_ab_taskConfigVibrationIntensityOperation;
    }else if ([cmd isEqualToString:@"26"]) {
        //清除马达异常状态
        operationID = mk_ab_taskResetMotorStateOperation;
    }else if ([cmd isEqualToString:@"27"]) {
        //配置指示灯开关状态
        operationID = mk_ab_taskConfigIndicatorSettingsOperation;
    }else if ([cmd isEqualToString:@"28"]) {
        //配置充电自动开机开关
        operationID = mk_ab_taskConfigAutoPowerOnOperation;
    }else if ([cmd isEqualToString:@"2b"]) {
        //配置NTP服务器
        operationID = mk_ab_taskConfigNtpUrlOperation;
    }else if ([cmd isEqualToString:@"2c"]) {
        //配置NTP同步时间间隔
        operationID = mk_ab_taskConfigNtpSyncIntervalOperation;
    }else if ([cmd isEqualToString:@"2d"]) {
        //配置盲区续传开关
        operationID = mk_ab_taskConfigContinuityTransferFunctionStatusOperation;
    }else if ([cmd isEqualToString:@"30"]) {
        //配置是否需要连接密码
        operationID = mk_ab_taskConfigNeedPasswordOperation;
    }else if ([cmd isEqualToString:@"31"]) {
        //配置连接密码
        operationID = mk_ab_taskConfigPasswordOperation;
    }else if ([cmd isEqualToString:@"32"]) {
        //配置蓝牙广播超时时间
        operationID = mk_ab_taskConfigBroadcastTimeoutOperation;
    }else if ([cmd isEqualToString:@"33"]) {
        //配置蓝牙TX Power
        operationID = mk_ab_taskConfigTxPowerOperation;
    }else if ([cmd isEqualToString:@"34"]) {
        //配置蓝牙广播名称
        operationID = mk_ab_taskConfigDeviceNameOperation;
    }else if ([cmd isEqualToString:@"35"]) {
        //配置蓝牙广播间隔
        operationID = mk_ab_taskConfigAdvIntervalOperation;
    }else if ([cmd isEqualToString:@"3f"]) {
        //配置待机模式定位策略
        operationID = mk_ab_taskConfigStandbyModePositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"40"]) {
        //设置定期模式定位策略
        operationID = mk_ab_taskConfigPeriodicModePositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"41"]) {
        //设置定期模式上报间隔
        operationID = mk_ab_taskConfigPeriodicModeReportIntervalOperation;
    }else if ([cmd isEqualToString:@"42"]) {
        //设置定时模式定位策略
        operationID = mk_ab_taskConfigTimingModePositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"43"]) {
        //设置定时模式时间点
        operationID = mk_ab_taskConfigTimingModeReportingTimePointOperation;
    }else if ([cmd isEqualToString:@"44"]) {
        //设置运动模式事件
        operationID = mk_ab_taskConfigMotionModeEventsOperation;
    }else if ([cmd isEqualToString:@"46"]) {
        //设置运动开始定位策略
        operationID = mk_ab_taskConfigMotionModePosStrategyOnStartOperation;
    }else if ([cmd isEqualToString:@"47"]) {
        //设置运动中定位间隔
        operationID = mk_ab_taskConfigMotionModeReportIntervalInTripOperation;
    }else if ([cmd isEqualToString:@"48"]) {
        //设置运动中定位策略
        operationID = mk_ab_taskConfigMotionModePosStrategyInTripOperation;
    }else if ([cmd isEqualToString:@"49"]) {
        //设置运动结束判断时间
        operationID = mk_ab_taskConfigMotionModeTripEndTimeoutOperation;
    }else if ([cmd isEqualToString:@"4a"]) {
        //设置运动结束定位次数
        operationID = mk_ab_taskConfigMotionModeNumberOfFixOnEndOperation;
    }else if ([cmd isEqualToString:@"4b"]) {
        //设置运动结束定位间隔
        operationID = mk_ab_taskConfigMotionModeReportIntervalOnEndOperation;
    }else if ([cmd isEqualToString:@"4c"]) {
        //设置运动结束定位策略
        operationID = mk_ab_taskConfigMotionModePosStrategyOnEndOperation;
    }else if ([cmd isEqualToString:@"4d"]) {
        //配置静止状态下的定位策略
        operationID = mk_ab_taskConfigMotionModePosStrategyOnStationaryOperation;
    }else if ([cmd isEqualToString:@"4e"]) {
        //配置静止状态下的定位间隔
        operationID = mk_ab_taskConfigMotionModeReportIntervalOnStationaryOperation;
    }else if ([cmd isEqualToString:@"50"]) {
        //配置蓝牙扫描PHY选择
        operationID = mk_ab_taskConfigScanningPHYTypeOperation;
    }else if ([cmd isEqualToString:@"51"]) {
        //配置rssi过滤规则
        operationID = mk_ab_taskConfigRssiFilterValueOperation;
    }else if ([cmd isEqualToString:@"52"]) {
        //配置广播内容过滤逻辑
        operationID = mk_ab_taskConfigFilterRelationshipOperation;
    }else if ([cmd isEqualToString:@"53"]) {
        //配置精准过滤MAC开关
        operationID = mk_ab_taskConfigFilterByMacPreciseMatchOperation;
    }else if ([cmd isEqualToString:@"54"]) {
        //配置反向过滤MAC开关
        operationID = mk_ab_taskConfigFilterByMacReverseFilterOperation;
    }else if ([cmd isEqualToString:@"55"]) {
        //配置MAC过滤规则
        operationID = mk_ab_taskConfigFilterMACAddressListOperation;
    }else if ([cmd isEqualToString:@"56"]) {
        //配置精准过滤Adv Name开关
        operationID = mk_ab_taskConfigFilterByAdvNamePreciseMatchOperation;
    }else if ([cmd isEqualToString:@"57"]) {
        //配置反向过滤Adv Name开关
        operationID = mk_ab_taskConfigFilterByAdvNameReverseFilterOperation;
    }else if ([cmd isEqualToString:@"5a"]) {
        //配置iBeacon类型过滤开关
        operationID = mk_ab_taskConfigFilterByBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"5b"]) {
        //配置iBeacon类型过滤Major范围
        operationID = mk_ab_taskConfigFilterByBeaconMajorOperation;
    }else if ([cmd isEqualToString:@"5c"]) {
        //配置iBeacon类型过滤Minor范围
        operationID = mk_ab_taskConfigFilterByBeaconMinorOperation;
    }else if ([cmd isEqualToString:@"5d"]) {
        //配置iBeacon类型过滤UUID
        operationID = mk_ab_taskConfigFilterByBeaconUUIDOperation;
    }else if ([cmd isEqualToString:@"5e"]) {
        //配置UID类型过滤开关
        operationID = mk_ab_taskConfigFilterByUIDStatusOperation;
    }else if ([cmd isEqualToString:@"5f"]) {
        //配置UID类型过滤Namespace ID.
        operationID = mk_ab_taskConfigFilterByUIDNamespaceIDOperation;
    }else if ([cmd isEqualToString:@"60"]) {
        //配置UID类型过滤Instace ID.
        operationID = mk_ab_taskConfigFilterByUIDInstanceIDOperation;
    }else if ([cmd isEqualToString:@"61"]) {
        //配置URL类型过滤开关
        operationID = mk_ab_taskConfigFilterByURLStatusOperation;
    }else if ([cmd isEqualToString:@"62"]) {
        //配置URL类型过滤的内容
        operationID = mk_ab_taskConfigFilterByURLContentOperation;
    }else if ([cmd isEqualToString:@"63"]) {
        //配置TLM类型开关
        operationID = mk_ab_taskConfigFilterByTLMStatusOperation;
    }else if ([cmd isEqualToString:@"64"]) {
        //配置TLM过滤数据类型
        operationID = mk_ab_taskConfigFilterByTLMVersionOperation;
    }else if ([cmd isEqualToString:@"65"]) {
        //配置BXP-iBeacon类型过滤开关
        operationID = mk_ab_taskConfigFilterByBXPBeaconStatusOperation;
    }else if ([cmd isEqualToString:@"66"]) {
        //配置BXP-iBeacon类型过滤Major范围
        operationID = mk_ab_taskConfigFilterByBXPBeaconMajorOperation;
    }else if ([cmd isEqualToString:@"67"]) {
        //配置BXP-iBeacon类型过滤Minor范围
        operationID = mk_ab_taskConfigFilterByBXPBeaconMinorOperation;
    }else if ([cmd isEqualToString:@"68"]) {
        //配置BXP-iBeacon类型过滤UUID
        operationID = mk_ab_taskConfigFilterByBXPBeaconUUIDOperation;
    }else if ([cmd isEqualToString:@"69"]) {
        //配置BXP-DeviceInfo过滤开关
        operationID = mk_ab_taskConfigFilterByBXPDeviceInfoStatusOperation;
    }else if ([cmd isEqualToString:@"6a"]) {
        //配置BeaconX Pro-ACC设备过滤开关
        operationID = mk_ab_taskConfigBXPAccFilterStatusOperation;
    }else if ([cmd isEqualToString:@"6b"]) {
        //配置BeaconX Pro-TH设备过滤开关
        operationID = mk_ab_taskConfigBXPTHFilterStatusOperation;
    }else if ([cmd isEqualToString:@"6c"]) {
        //配置BXP-Button过滤开关
        operationID = mk_ab_taskConfigFilterByBXPButtonStatusOperation;
    }else if ([cmd isEqualToString:@"6d"]) {
        //配置BXP-Button类型过滤内容
        operationID = mk_ab_taskConfigFilterByBXPButtonAlarmStatusOperation;
    }else if ([cmd isEqualToString:@"6e"]) {
        //配置BXP-TagID类型过滤开关
        operationID = mk_ab_taskConfigFilterByBXPTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"6f"]) {
        //配置BXP-TagID类型精准过滤Tag-ID开关
        operationID = mk_ab_taskConfigPreciseMatchTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"70"]) {
        //配置BXP-TagID类型反向过滤Tag-ID开关
        operationID = mk_ab_taskConfigReverseFilterTagIDStatusOperation;
    }else if ([cmd isEqualToString:@"71"]) {
        //配置BXP-TagID过滤规则
        operationID = mk_ab_taskConfigFilterBXPTagIDListOperation;
    }else if ([cmd isEqualToString:@"72"]) {
        //配置PIR设备过滤开关
        operationID = mk_ab_taskConfigFilterByPirStatusOperation;
    }else if ([cmd isEqualToString:@"73"]) {
        //配置PIR设备过滤sensor_detection_status
        operationID = mk_ab_taskConfigFilterByPirDetectionStatusOperation;
    }else if ([cmd isEqualToString:@"74"]) {
        //配置PIR设备过滤sensor_sensitivity
        operationID = mk_ab_taskConfigFilterByPirSensorSensitivityOperation;
    }else if ([cmd isEqualToString:@"75"]) {
        //配置PIR设备过滤door_status
        operationID = mk_ab_taskConfigFilterByPirDoorStatusOperation;
    }else if ([cmd isEqualToString:@"76"]) {
        //配置PIR设备过滤delay_response_status
        operationID = mk_ab_taskConfigFilterByPirDelayResponseStatusOperation;
    }else if ([cmd isEqualToString:@"77"]) {
        //配置PIR设备Major过滤范围
        operationID = mk_ab_taskConfigFilterByPirMajorOperation;
    }else if ([cmd isEqualToString:@"78"]) {
        //配置PIR设备Minor过滤范围
        operationID = mk_ab_taskConfigFilterByPirMinorOperation;
    }else if ([cmd isEqualToString:@"79"]) {
        //配置Other过滤关系开关
        operationID = mk_ab_taskConfigFilterByOtherStatusOperation;
    }else if ([cmd isEqualToString:@"7a"]) {
        //配置Other过滤条件逻辑关系
        operationID = mk_ab_taskConfigFilterByOtherRelationshipOperation;
    }else if ([cmd isEqualToString:@"7f"]) {
        //配置WIFI RSSI过滤规则
        operationID = mk_ab_taskConfigWifiRssiFilterOperation;
    }else if ([cmd isEqualToString:@"7b"]) {
        //配置Other过滤条件列表
        operationID = mk_ab_taskConfigFilterByOtherConditionsOperation;
    }else if ([cmd isEqualToString:@"80"]) {
        //配置wifi定位机制
        operationID = mk_ab_taskConfigWifiFixMechanismOperation;
    }else if ([cmd isEqualToString:@"81"]) {
        //配置WIFI扫描超时时间
        operationID = mk_ab_taskConfigWifiPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"82"]) {
        //配置WIFI定位成功BSSID数量
        operationID = mk_ab_taskConfigWifiNumberOfBSSIDOperation;
    }else if ([cmd isEqualToString:@"83"]) {
        //配置蓝牙定位机制
        operationID = mk_ab_taskConfigBluetoothFixMechanismOperation;
    }else if ([cmd isEqualToString:@"84"]) {
        //配置蓝牙定位超时时间
        operationID = mk_ab_taskConfigBlePositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"85"]) {
        //配置蓝牙定位mac数量
        operationID = mk_ab_taskConfigBlePositioningNumberOfMacOperation;
    }else if ([cmd isEqualToString:@"86"]) {
        //配置GPS定位超时时间(L76C)
        operationID = mk_ab_taskConfigLCPositioningTimeoutOperation;
    }else if ([cmd isEqualToString:@"87"]) {
        //配置PDOP(L76C)
        operationID = mk_ab_taskConfigLCPDOPOperation;
    }else if ([cmd isEqualToString:@"88"]) {
        //配置APN Username
        operationID = mk_ab_taskConfigNetworkApnUsernameOperation;
    }else if ([cmd isEqualToString:@"89"]) {
        //配置APN Password
        operationID = mk_ab_taskConfigNetworkApnPasswordOperation;
    }else if ([cmd isEqualToString:@"90"]) {
        //配置APN
        operationID = mk_ab_taskConfigNetworkApnOperation;
    }else if ([cmd isEqualToString:@"91"]) {
        //配置网络制式
        operationID = mk_ab_taskConfigNetworkPriorityOperation;
    }else if ([cmd isEqualToString:@"92"]) {
        //配置网络通信数据格式
        operationID = mk_ab_taskConfigNetworkFormatterOperation;
    }else if ([cmd isEqualToString:@"93"]) {
        //配置网络重连间隔
        operationID = mk_ab_taskConfigNetworkReconnetIntervalOperation;
    }else if ([cmd isEqualToString:@"95"]) {
        //配置MQTT服务器域名
        operationID = mk_ab_taskConfigServerHostOperation;
    }else if ([cmd isEqualToString:@"96"]) {
        //配置MQTT服务器端口
        operationID = mk_ab_taskConfigServerPortOperation;
    }else if ([cmd isEqualToString:@"99"]) {
        //配置MQTT Clean Session
        operationID = mk_ab_taskConfigServerCleanSessionOperation;
    }else if ([cmd isEqualToString:@"9a"]) {
        //配置ClientID
        operationID = mk_ab_taskConfigClientIDOperation;
    }else if ([cmd isEqualToString:@"9b"]) {
        //配置MQTT KeepAlive
        operationID = mk_ab_taskConfigServerKeepAliveOperation;
    }else if ([cmd isEqualToString:@"9c"]) {
        //配置MQTT Qos
        operationID = mk_ab_taskConfigServerQosOperation;
    }else if ([cmd isEqualToString:@"9d"]) {
        //配置Subscribe topic
        operationID = mk_ab_taskConfigSubscibeTopicOperation;
    }else if ([cmd isEqualToString:@"9e"]) {
        //配置Publish topic
        operationID = mk_ab_taskConfigPublishTopicOperation;
    }else if ([cmd isEqualToString:@"9f"]) {
        //配置LWT 开关
        operationID = mk_ab_taskConfigLWTStatusOperation;
    }else if ([cmd isEqualToString:@"a0"]) {
        //配置LWT Qos
        operationID = mk_ab_taskConfigLWTQosOperation;
    }else if ([cmd isEqualToString:@"a1"]) {
        //配置LWT Retain
        operationID = mk_ab_taskConfigLWTRetainOperation;
    }else if ([cmd isEqualToString:@"a2"]) {
        //配置LWT topic
        operationID = mk_ab_taskConfigLWTTopicOperation;
    }else if ([cmd isEqualToString:@"a3"]) {
        //配置LWT payload
        operationID = mk_ab_taskConfigLWTPayloadOperation;
    }else if ([cmd isEqualToString:@"a4"]) {
        //配置MTQQ服务器通信加密方式
        operationID = mk_ab_taskConfigConnectModeOperation;
    }else if ([cmd isEqualToString:@"b0"]) {
        //配置下行请求定位策略
        operationID = mk_ab_taskConfigDownlinkPositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"b1"]) {
        //配置闲置功能使能
        operationID = mk_ab_taskConfigManDownDetectionStatusOperation;
    }else if ([cmd isEqualToString:@"b2"]) {
        //配置ManDown定位策略
        operationID = mk_ab_taskConfigManDownPositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"b3"]) {
        //配置ManDown检测超时时间
        operationID = mk_ab_taskConfigManDownDetectionTimeoutOperation;
    }else if ([cmd isEqualToString:@"b4"]) {
        //配置ManDown定位数据上报间隔
        operationID = mk_ab_taskConfigManDownReportIntervalOperation;
    }else if ([cmd isEqualToString:@"b5"]) {
        //配置报警类型选择
        operationID = mk_ab_taskConfigAlarmTypeOperation;
    }else if ([cmd isEqualToString:@"b6"]) {
        //配置退出报警按键
        operationID = mk_ab_taskConfigExitAlarmTypeTimeOperation;
    }else if ([cmd isEqualToString:@"b7"]) {
        //配置Alert报警触发按键模式
        operationID = mk_ab_taskConfigAlertAlarmTriggerModeOperation;
    }else if ([cmd isEqualToString:@"b8"]) {
        //配置Alert报警定位策略
        operationID = mk_ab_taskConfigAlertAlarmPositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"b9"]) {
        //配置Alert报警事件通知
        operationID = mk_ab_taskConfigAlertAlarmNotifyEventOperation;
    }else if ([cmd isEqualToString:@"ba"]) {
        //配置SOS报警触发按键模式
        operationID = mk_ab_taskConfigSosAlarmTriggerModeOperation;
    }else if ([cmd isEqualToString:@"bb"]) {
        //配置SOS报警定位策略
        operationID = mk_ab_taskConfigSosAlarmPositioningStrategyOperation;
    }else if ([cmd isEqualToString:@"bc"]) {
        //配置SOS报警定位数据上报间隔
        operationID = mk_ab_taskConfigSosAlarmReportIntervalOperation;
    }else if ([cmd isEqualToString:@"bd"]) {
        //配置SOS报警事件通知
        operationID = mk_ab_taskConfigSosAlarmNotifyEventOperation;
    }else if ([cmd isEqualToString:@"be"]) {
        //配置三轴数据上报间隔
        operationID = mk_ab_taskConfigAxisDataReportIntervalOperation;
    }else if ([cmd isEqualToString:@"bf"]) {
        //配置三轴数据上报开关
        operationID = mk_ab_taskConfigAxisDataReportStatusOperation;
    }else if ([cmd isEqualToString:@"c0"]) {
        //读取多少天本地存储的数据
        operationID = mk_ab_taskReadNumberOfDaysStoredDataOperation;
    }else if ([cmd isEqualToString:@"c1"]) {
        //清除存储的所有数据
        operationID = mk_ab_taskClearAllDatasOperation;
    }else if ([cmd isEqualToString:@"c2"]) {
        //暂停/恢复数据传输
        operationID = mk_ab_taskPauseSendLocalDataOperation;
    }
    
    return [self dataParserGetDataSuccess:@{@"success":@(success)} operationID:operationID];
}



#pragma mark -

+ (NSDictionary *)dataParserGetDataSuccess:(NSDictionary *)returnData operationID:(mk_ab_taskOperationID)operationID{
    if (!returnData) {
        return @{};
    }
    return @{@"returnData":returnData,@"operationID":@(operationID)};
}

@end
