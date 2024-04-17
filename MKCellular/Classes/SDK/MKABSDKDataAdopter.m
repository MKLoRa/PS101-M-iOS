//
//  MKABSDKDataAdopter.m
//  MKCellular_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABSDKDataAdopter.h"

#import "MKBLEBaseSDKDefines.h"
#import "MKBLEBaseSDKAdopter.h"

@implementation MKABSDKDataAdopter

+ (NSString *)lorawanRegionString:(mk_ab_loraWanRegion)region {
    switch (region) {
        case mk_ab_loraWanRegionAS923:
            return @"00";
        case mk_ab_loraWanRegionAU915:
            return @"01";
        case mk_ab_loraWanRegionCN470:
            return @"02";
        case mk_ab_loraWanRegionCN779:
            return @"03";
        case mk_ab_loraWanRegionEU433:
            return @"04";
        case mk_ab_loraWanRegionEU868:
            return @"05";
        case mk_ab_loraWanRegionKR920:
            return @"06";
        case mk_ab_loraWanRegionIN865:
            return @"07";
        case mk_ab_loraWanRegionUS915:
            return @"08";
        case mk_ab_loraWanRegionRU864:
            return @"09";
        case mk_ab_loraWanRegionAS923_1:
            return @"0a";
        case mk_ab_loraWanRegionAS923_2:
            return @"0b";
        case mk_ab_loraWanRegionAS923_3:
            return @"0c";
        case mk_ab_loraWanRegionAS923_4:
            return @"0d";
    }
}

+ (NSString *)fetchTxPower:(mk_ab_txPower)txPower {
    switch (txPower) {
        case mk_ab_txPower8dBm:
            return @"08";
        case mk_ab_txPower7dBm:
            return @"07";
        case mk_ab_txPower6dBm:
            return @"06";
        case mk_ab_txPower5dBm:
            return @"05";
        case mk_ab_txPower4dBm:
            return @"04";
        case mk_ab_txPower3dBm:
            return @"03";
        case mk_ab_txPower2dBm:
            return @"02";
        case mk_ab_txPower0dBm:
            return @"00";
        case mk_ab_txPowerNeg4dBm:
            return @"fc";
        case mk_ab_txPowerNeg8dBm:
            return @"f8";
        case mk_ab_txPowerNeg12dBm:
            return @"f4";
        case mk_ab_txPowerNeg16dBm:
            return @"f0";
        case mk_ab_txPowerNeg20dBm:
            return @"ec";
        case mk_ab_txPowerNeg40dBm:
            return @"d8";
    }
}

+ (NSString *)fetchTxPowerValueString:(NSString *)content {
    if ([content isEqualToString:@"08"]) {
        return @"8dBm";
    }
    if ([content isEqualToString:@"07"]) {
        return @"7dBm";
    }
    if ([content isEqualToString:@"06"]) {
        return @"6dBm";
    }
    if ([content isEqualToString:@"05"]) {
        return @"5dBm";
    }
    if ([content isEqualToString:@"04"]) {
        return @"4dBm";
    }
    if ([content isEqualToString:@"03"]) {
        return @"3dBm";
    }
    if ([content isEqualToString:@"02"]) {
        return @"2dBm";
    }
    if ([content isEqualToString:@"00"]) {
        return @"0dBm";
    }
    if ([content isEqualToString:@"fc"]) {
        return @"-4dBm";
    }
    if ([content isEqualToString:@"f8"]) {
        return @"-8dBm";
    }
    if ([content isEqualToString:@"f4"]) {
        return @"-12dBm";
    }
    if ([content isEqualToString:@"f0"]) {
        return @"-16dBm";
    }
    if ([content isEqualToString:@"ec"]) {
        return @"-20dBm";
    }
    if ([content isEqualToString:@"d8"]) {
        return @"-40dBm";
    }
    return @"0dBm";
}

+ (NSString *)fetchDataFormatString:(mk_ab_dataFormat)dataType {
    switch (dataType) {
        case mk_ab_dataFormat_DAS:
            return @"00";
        case mk_ab_dataFormat_Customer:
            return @"01";
    }
}

+ (NSString *)fetchPHYTypeString:(mk_ab_PHYMode)mode {
    switch (mode) {
        case mk_ab_PHYMode_BLE4:
            return @"00";
        case mk_ab_PHYMode_BLE5:
            return @"01";
        case mk_ab_PHYMode_BLE4AndBLE5:
            return @"02";
        case mk_ab_PHYMode_CodedBLE5:
            return @"03";
    }
}

+ (NSArray <NSString *>*)parseFilterMacList:(NSString *)content {
    if (!MKValidStr(content) || content.length < 4) {
        return @[];
    }
    NSInteger index = 0;
    NSMutableArray *dataList = [NSMutableArray array];
    for (NSInteger i = 0; i < content.length; i ++) {
        if (index >= content.length) {
            break;
        }
        NSInteger subLen = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(index, 2)];
        index += 2;
        if (content.length < (index + subLen * 2)) {
            break;
        }
        NSString *subContent = [content substringWithRange:NSMakeRange(index, subLen * 2)];
        index += subLen * 2;
        [dataList addObject:subContent];
    }
    return dataList;
}

+ (NSArray <NSString *>*)parseFilterAdvNameList:(NSArray <NSData *>*)contentList {
    if (!MKValidArray(contentList)) {
        return @[];
    }
    NSMutableData *contentData = [[NSMutableData alloc] init];
    for (NSInteger i = 0; i < contentList.count; i ++) {
        NSData *tempData = contentList[i];
        if (![tempData isKindOfClass:NSData.class]) {
            return @[];
        }
        [contentData appendData:tempData];
    }
    if (!MKValidData(contentData)) {
        return @[];
    }
    NSInteger index = 0;
    NSMutableArray *advNameList = [NSMutableArray array];
    for (NSInteger i = 0; i < contentData.length; i ++) {
        if (index >= contentData.length) {
            break;
        }
        NSData *lenData = [contentData subdataWithRange:NSMakeRange(index, 1)];
        NSString *lenString = [MKBLEBaseSDKAdopter hexStringFromData:lenData];
        NSInteger subLen = [MKBLEBaseSDKAdopter getDecimalWithHex:lenString range:NSMakeRange(0, lenString.length)];
        NSData *subData = [contentData subdataWithRange:NSMakeRange(index + 1, subLen)];
        NSString *advName = [[NSString alloc] initWithData:subData encoding:NSUTF8StringEncoding];
        if (advName) {
            [advNameList addObject:advName];
        }
        index += (subLen + 1);
    }
    return advNameList;
}

+ (NSString *)parseFilterUrlContent:(NSArray <NSData *>*)contentList {
    if (!MKValidArray(contentList)) {
        return @"";
    }
    NSMutableData *contentData = [[NSMutableData alloc] init];
    for (NSInteger i = 0; i < contentList.count; i ++) {
        NSData *tempData = contentList[i];
        if (![tempData isKindOfClass:NSData.class]) {
            return @[];
        }
        [contentData appendData:tempData];
    }
    if (!MKValidData(contentData)) {
        return @"";
    }
    NSString *url = [[NSString alloc] initWithData:contentData encoding:NSUTF8StringEncoding];
    return (MKValidStr(url) ? url : @"");
}

+ (NSString *)parseOtherRelationship:(NSString *)other {
    if (!MKValidStr(other)) {
        return @"0";
    }
    if ([other isEqualToString:@"00"]) {
        //A
        return @"0";
    }
    if ([other isEqualToString:@"01"]) {
        //A&B
        return @"1";
    }
    if ([other isEqualToString:@"02"]) {
        //A|B
        return @"2";
    }
    if ([other isEqualToString:@"03"]) {
        //A & B & C
        return @"3";
    }
    if ([other isEqualToString:@"04"]) {
        //(A & B) | C
        return @"4";
    }
    if ([other isEqualToString:@"05"]) {
        //A | B | C
        return @"5";
    }
    return @"0";
}

+ (NSArray *)parseOtherFilterConditionList:(NSString *)content {
    if (!MKValidStr(content) || content.length < 4) {
        return @[];
    }
    NSInteger index = 0;
    NSMutableArray *dataList = [NSMutableArray array];
    for (NSInteger i = 0; i < content.length; i ++) {
        if (index >= content.length) {
            break;
        }
        NSInteger subLen = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(index, 2)];
        index += 2;
        if (content.length < (index + subLen * 2)) {
            break;
        }
        NSString *subContent = [content substringWithRange:NSMakeRange(index, subLen * 2)];
        
        NSString *type = [subContent substringWithRange:NSMakeRange(0, 2)];
        NSString *start = [MKBLEBaseSDKAdopter getDecimalStringWithHex:subContent range:NSMakeRange(2, 2)];
        NSString *end = [MKBLEBaseSDKAdopter getDecimalStringWithHex:subContent range:NSMakeRange(4, 2)];
        NSString *data = [subContent substringFromIndex:6];
        
        NSDictionary *dataDic = @{
            @"type":type,
            @"start":start,
            @"end":end,
            @"data":(data ? data : @""),
        };
        
        index += subLen * 2;
        [dataList addObject:dataDic];
    }
    return dataList;
}

+ (NSString *)parseOtherRelationshipToCmd:(mk_ab_filterByOther)relationship {
    switch (relationship) {
        case mk_ab_filterByOther_A:
            return @"00";
        case mk_ab_filterByOther_AB:
            return @"01";
        case mk_ab_filterByOther_AOrB:
            return @"02";
        case mk_ab_filterByOther_ABC:
            return @"03";
        case mk_ab_filterByOther_ABOrC:
            return @"04";
        case mk_ab_filterByOther_AOrBOrC:
            return @"05";
    }
}

+ (BOOL)isConfirmRawFilterProtocol:(id <mk_ab_BLEFilterRawDataProtocol>)protocol {
    if (![protocol conformsToProtocol:@protocol(mk_ab_BLEFilterRawDataProtocol)]) {
        return NO;
    }
    if (!MKValidStr(protocol.dataType)) {
        //新需求，DataType为空等同于00，
        protocol.dataType = @"00";
    }
    if ([protocol.dataType isEqualToString:@"00"]) {
        protocol.minIndex = 0;
        protocol.maxIndex = 0;
    }
    if (!MKValidStr(protocol.dataType) || protocol.dataType.length != 2 || ![MKBLEBaseSDKAdopter checkHexCharacter:protocol.dataType]) {
        return NO;
    }
    if (protocol.minIndex == 0 && protocol.maxIndex == 0) {
        if (!MKValidStr(protocol.rawData) || protocol.rawData.length > 58 || ![MKBLEBaseSDKAdopter checkHexCharacter:protocol.rawData] || (protocol.rawData.length % 2 != 0)) {
            return NO;
        }
        return YES;
    }
    if (protocol.minIndex < 0 || protocol.minIndex > 29 || protocol.maxIndex < 0 || protocol.maxIndex > 29) {
        return NO;
    }
    if (protocol.minIndex == 0 && protocol.maxIndex != 0) {
        return NO;
    }
    if (protocol.maxIndex < protocol.minIndex) {
        return NO;
    }
    if (!MKValidStr(protocol.rawData) || protocol.rawData.length > 58 || ![MKBLEBaseSDKAdopter checkHexCharacter:protocol.rawData]) {
        return NO;
    }
    NSInteger totalLen = (protocol.maxIndex - protocol.minIndex + 1) * 2;
    if (protocol.rawData.length != totalLen) {
        return NO;
    }
    return YES;
}

+ (NSString *)fetchDeviceModeValue:(mk_ab_deviceMode)deviceMode {
    switch (deviceMode) {
        case mk_ab_deviceMode_standbyMode:
            return @"00";
        case mk_ab_deviceMode_timingMode:
            return @"01";
        case mk_ab_deviceMode_periodicMode:
            return @"02";
        case mk_ab_deviceMode_motionMode:
            return @"03";
    }
}

+ (NSString *)fetchPositioningStrategyCommand:(mk_ab_positioningStrategy)strategy {
    switch (strategy) {
        case mk_ab_positioningStrategy_wifi:
            return @"00";
        case mk_ab_positioningStrategy_ble:
            return @"01";
        case mk_ab_positioningStrategy_gps:
            return @"02";
        case mk_ab_positioningStrategy_wifiAndGps:
            return @"03";
        case mk_ab_positioningStrategy_bleAndGps:
            return @"04";
        case mk_ab_positioningStrategy_wifiAndBle:
            return @"05";
        case mk_ab_positioningStrategy_wifiAndBleAndGps:
            return @"06";
    }
}

+ (NSString *)fetchTimingModeReportingTimePoint:(NSArray <mk_ab_timingModeReportingTimePointProtocol>*)dataList {
    if (dataList.count > 10) {
        return @"";
    }
    if (!MKValidArray(dataList)) {
        return @"00";
    }
    NSString *len = [MKBLEBaseSDKAdopter fetchHexValue:dataList.count byteLen:1];
    NSString *resultString = len;
    for (NSInteger i = 0; i < dataList.count; i ++) {
        id <mk_ab_timingModeReportingTimePointProtocol>data = dataList[i];
        if (data.hour < 0 || data.hour > 23 || data.minuteGear < 0 || data.minuteGear > 3) {
            return @"";
        }
        NSInteger timeValue = 0;
        if (data.hour == 0 && data.minuteGear == 0) {
            timeValue = 96;
        }else {
            timeValue = 4 * data.hour + data.minuteGear;
        }
        NSString *timeString = [MKBLEBaseSDKAdopter fetchHexValue:timeValue byteLen:1];
        resultString = [resultString stringByAppendingString:timeString];
    }
    return resultString;
}

+ (NSArray <NSDictionary *>*)parseTimingModeReportingTimePoint:(NSString *)content {
    if (!MKValidStr(content) || content.length < 2) {
        return @[];
    }
    if ([content isEqualToString:@"00"]) {
        return @[];
    }
    NSInteger totalByte = content.length / 2;
    NSMutableArray *tempList = [NSMutableArray array];
    
    for (NSInteger i = 0; i < totalByte; i ++) {
        NSString *tempString = [content substringWithRange:NSMakeRange(i * 2, 2)];
        NSInteger tempValue = [MKBLEBaseSDKAdopter getDecimalWithHex:tempString range:NSMakeRange(0, tempString.length)];
        NSInteger hour = 0;
        NSInteger minuteGear = 0;
        if (tempValue < 96) {
            //如果是96，表示00:00
            hour = tempValue / 4;
            minuteGear = tempValue % 4;
        }
        [tempList addObject:@{
            @"hour":@(hour),
            @"minuteGear":@(minuteGear),
        }];
    }
    
    return tempList;
}

+ (NSDictionary *)fetchIndicatorSettings:(NSString *)content {
    NSString *lowBinary = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(4, 2)]];
    BOOL deviceState = [[lowBinary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
    BOOL LowPower = [[lowBinary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
    BOOL charging = [[lowBinary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
    BOOL fullCharge = [[lowBinary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
    BOOL bluetoothConnection = [[lowBinary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
    BOOL inFix = [[lowBinary substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
    BOOL fixSuccessful = [[lowBinary substringWithRange:NSMakeRange(1, 1)] isEqualToString:@"1"];
    BOOL failToFix = [[lowBinary substringWithRange:NSMakeRange(0, 1)] isEqualToString:@"1"];
    
    NSString *centerBinary = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(2, 2)]];
    BOOL alert = [[centerBinary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
    BOOL sos = [[centerBinary substringWithRange:NSMakeRange(6, 1)] isEqualToString:@"1"];
    BOOL noSIMCardDetected = [[centerBinary substringWithRange:NSMakeRange(5, 1)] isEqualToString:@"1"];
    BOOL joiningCellularNetwork = [[centerBinary substringWithRange:NSMakeRange(4, 1)] isEqualToString:@"1"];
    BOOL cellularNetworkConnected = [[centerBinary substringWithRange:NSMakeRange(3, 1)] isEqualToString:@"1"];
    BOOL mqttServerConnected = [[centerBinary substringWithRange:NSMakeRange(2, 1)] isEqualToString:@"1"];
    BOOL otaUpdating = [[centerBinary substringWithRange:NSMakeRange(1, 1)] isEqualToString:@"1"];
    BOOL otaSuccess = [[centerBinary substringWithRange:NSMakeRange(0, 1)] isEqualToString:@"1"];
    
    NSString *highBinary = [MKBLEBaseSDKAdopter binaryByhex:[content substringWithRange:NSMakeRange(0, 2)]];
    BOOL otaFailed = [[highBinary substringWithRange:NSMakeRange(7, 1)] isEqualToString:@"1"];
    
    return @{
        @"deviceState":@(deviceState),
        @"lowPower":@(LowPower),
        @"charging":@(charging),
        @"fullCharge":@(fullCharge),
        @"bluetoothConnection":@(bluetoothConnection),
        @"inFix":@(inFix),
        @"fixSuccessful":@(fixSuccessful),
        @"failToFix":@(failToFix),
        
        @"alert":@(alert),
        @"sos":@(sos),
        @"noSIMCardDetected":@(noSIMCardDetected),
        @"joiningCellularNetwork":@(joiningCellularNetwork),
        @"cellularNetworkConnected":@(cellularNetworkConnected),
        @"mqttServerConnected":@(mqttServerConnected),
        @"otaUpdating":@(otaUpdating),
        @"otaSuccess":@(otaSuccess),
        
        @"otaFailed":@(otaFailed)
    };
}

+ (NSString *)parseIndicatorSettingsCommand:(id <mk_ab_indicatorSettingsProtocol>)protocol {
    if (![protocol conformsToProtocol:@protocol(mk_ab_indicatorSettingsProtocol)]) {
        return @"";
    }
    NSString *deviceState = (protocol.deviceState ? @"1" : @"0");
    NSString *lowPower = (protocol.lowPower ? @"1" : @"0");
    NSString *charging = (protocol.charging ? @"1" : @"0");
    NSString *fullCharge = (protocol.fullCharge ? @"1" : @"0");
    NSString *bluetoothConnection = (protocol.bluetoothConnection ? @"1" : @"0");
    NSString *inFix = (protocol.inFix ? @"1" : @"0");
    NSString *fixSuccessful = (protocol.fixSuccessful ? @"1" : @"0");
    NSString *failToFix = (protocol.failToFix ? @"1" : @"0");
    
    NSString *lowString = [NSString stringWithFormat:@"%@%@%@%@%@%@%@%@",failToFix,fixSuccessful,inFix,bluetoothConnection,fullCharge,charging,lowPower,deviceState];
    NSString *lowHex = [MKBLEBaseSDKAdopter getHexByBinary:lowString];
    
    NSString *alert = (protocol.alert ? @"1" : @"0");
    NSString *sos = (protocol.sos ? @"1" : @"0");
    NSString *noSIMCardDetected = (protocol.noSIMCardDetected ? @"1" : @"0");
    NSString *joiningCellularNetwork = (protocol.joiningCellularNetwork ? @"1" : @"0");
    NSString *cellularNetworkConnected = (protocol.cellularNetworkConnected ? @"1" : @"0");
    NSString *mqttServerConnected = (protocol.mqttServerConnected ? @"1" : @"0");
    NSString *otaUpdating = (protocol.otaUpdating ? @"1" : @"0");
    NSString *otaSuccess = (protocol.otaSuccess ? @"1" : @"0");
    NSString *centerString = [NSString stringWithFormat:@"%@%@%@%@%@%@%@%@",otaSuccess,otaUpdating,mqttServerConnected,cellularNetworkConnected,joiningCellularNetwork,noSIMCardDetected,sos,alert];
    NSString *centerHex = [MKBLEBaseSDKAdopter getHexByBinary:centerString];
    
    NSString *otaFailed = (protocol.otaFailed ? @"1" : @"0");
    NSString *hightString = [@"0000000" stringByAppendingString:otaFailed];
    NSString *highHex = [MKBLEBaseSDKAdopter getHexByBinary:hightString];
    
    return [NSString stringWithFormat:@"%@%@%@",highHex,centerHex,lowHex];
}

+ (NSString *)fetchLRPositioningSystemString:(mk_ab_positioningSystem)system {
    switch (system) {
        case mk_ab_positioningSystem_GPS:
            return @"00";
        case mk_ab_positioningSystem_Beidou:
            return @"01";
        case mk_ab_positioningSystem_GPSAndBeidou:
            return @"02";
    }
}

+ (NSString *)fetchBluetoothFixMechanismString:(mk_ab_bluetoothFixMechanism)priority {
    switch (priority) {
        case mk_ab_bluetoothFixMechanism_timePriority:
            return @"00";
        case mk_ab_bluetoothFixMechanism_rssiPriority:
            return @"01";
    }
}

+ (NSString *)fetchAsciiCode:(NSString *)value {
    if (!MKValidStr(value)) {
        return @"";
    }
    NSString *tempString = @"";
    for (NSInteger i = 0; i < value.length; i ++) {
        int asciiCode = [value characterAtIndex:i];
        tempString = [tempString stringByAppendingString:[NSString stringWithFormat:@"%1lx",(unsigned long)asciiCode]];
    }
    return tempString;
}

+ (NSString *)fetchConnectModeString:(mk_ab_connectMode)mode {
    switch (mode) {
        case mk_ab_connectMode_TCP:
            return @"00";
        case mk_ab_connectMode_CASignedServerCertificate:
            return @"01";
        case mk_ab_connectMode_CACertificate:
            return @"02";
        case mk_ab_connectMode_SelfSignedCertificates:
            return @"03";
    }
}

+ (NSString *)fetchMqttServerQosMode:(mk_ab_mqttServerQosMode)mode {
    switch (mode) {
        case mk_ab_mqttQosLevelAtMostOnce:
            return @"00";
        case mk_ab_mqttQosLevelAtLeastOnce:
            return @"01";
        case mk_ab_mqttQosLevelExactlyOnce:
            return @"02";
    }
}

@end
