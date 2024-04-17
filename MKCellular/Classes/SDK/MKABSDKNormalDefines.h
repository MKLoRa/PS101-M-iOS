#pragma mark ****************************************Enumerate************************************************

#pragma mark - MKABCentralManager

typedef NS_ENUM(NSInteger, mk_ab_centralConnectStatus) {
    mk_ab_centralConnectStatusUnknow,                                           //未知状态
    mk_ab_centralConnectStatusConnecting,                                       //正在连接
    mk_ab_centralConnectStatusConnected,                                        //连接成功
    mk_ab_centralConnectStatusConnectedFailed,                                  //连接失败
    mk_ab_centralConnectStatusDisconnect,
};

typedef NS_ENUM(NSInteger, mk_ab_centralManagerStatus) {
    mk_ab_centralManagerStatusUnable,                           //不可用
    mk_ab_centralManagerStatusEnable,                           //可用状态
};

typedef NS_ENUM(NSInteger, mk_ab_deviceMode) {
    mk_ab_deviceMode_standbyMode,         //Standby mode
    mk_ab_deviceMode_timingMode,          //Timing mode
    mk_ab_deviceMode_periodicMode,        //Periodic mode
    mk_ab_deviceMode_motionMode,          //Motion Mode
};

typedef NS_ENUM(NSInteger, mk_ab_alarmType) {
    mk_ab_alarmType_no,
    mk_ab_alarmType_alert,
    mk_ab_alarmType_sos
};

typedef NS_ENUM(NSInteger, mk_ab_alertAlarmTriggerMode) {
    mk_ab_alertAlarmTriggerMode_singleClick,
    mk_ab_alertAlarmTriggerMode_doubleClick,
    mk_ab_alertAlarmTriggerMode_longPressOneSecond,
    mk_ab_alertAlarmTriggerMode_longPressTwoSeconds,
    mk_ab_alertAlarmTriggerMode_longPressThreeSeconds
};

typedef NS_ENUM(NSInteger, mk_ab_lowPowerPrompt) {
    mk_ab_lowPowerPrompt_tenPercent,
    mk_ab_lowPowerPrompt_twentyPercent,
    mk_ab_lowPowerPrompt_thirtyPercent,
    mk_ab_lowPowerPrompt_fortyPercent,
    mk_ab_lowPowerPrompt_fiftyPercent,
    mk_ab_lowPowerPrompt_sixtyPercent,
};

typedef NS_ENUM(NSInteger, mk_ab_buzzerSoundType) {
    mk_ab_buzzerSoundType_no,
    mk_ab_buzzerSoundType_alarm,
    mk_ab_buzzerSoundType_normal,
};

typedef NS_ENUM(NSInteger, mk_ab_vibrationIntensity) {
    mk_ab_vibrationIntensity_no,
    mk_ab_vibrationIntensity_low,
    mk_ab_vibrationIntensity_medium,
    mk_ab_vibrationIntensity_high,
};

typedef NS_ENUM(NSInteger, mk_ab_positioningStrategy) {
    mk_ab_positioningStrategy_wifi,
    mk_ab_positioningStrategy_ble,
    mk_ab_positioningStrategy_gps,
    mk_ab_positioningStrategy_wifiAndGps,
    mk_ab_positioningStrategy_bleAndGps,
    mk_ab_positioningStrategy_wifiAndBle,
    mk_ab_positioningStrategy_wifiAndBleAndGps,
};

typedef NS_ENUM(NSInteger, mk_ab_filterRelationship) {
    mk_ab_filterRelationship_null,
    mk_ab_filterRelationship_mac,
    mk_ab_filterRelationship_advName,
    mk_ab_filterRelationship_rawData,
    mk_ab_filterRelationship_advNameAndRawData,
    mk_ab_filterRelationship_macAndadvNameAndRawData,
    mk_ab_filterRelationship_advNameOrRawData,
};

typedef NS_ENUM(NSInteger, mk_ab_filterByTLMVersion) {
    mk_ab_filterByTLMVersion_null,             //Do not filter data.
    mk_ab_filterByTLMVersion_0,                //Unencrypted TLM data.
    mk_ab_filterByTLMVersion_1,                //Encrypted TLM data.
};

typedef NS_ENUM(NSInteger, mk_ab_filterByOther) {
    mk_ab_filterByOther_A,                 //Filter by A condition.
    mk_ab_filterByOther_AB,                //Filter by A & B condition.
    mk_ab_filterByOther_AOrB,              //Filter by A | B condition.
    mk_ab_filterByOther_ABC,               //Filter by A & B & C condition.
    mk_ab_filterByOther_ABOrC,             //Filter by (A & B) | C condition.
    mk_ab_filterByOther_AOrBOrC,           //Filter by A | B | C condition.
};

typedef NS_ENUM(NSInteger, mk_ab_dataFormat) {
    mk_ab_dataFormat_DAS,
    mk_ab_dataFormat_Customer,
};

typedef NS_ENUM(NSInteger, mk_ab_wifiFixMechanism) {
    mk_ab_wifiFixMechanism_timePriority,
    mk_ab_wifiFixMechanism_rssiPriority,
};

typedef NS_ENUM(NSInteger, mk_ab_detectionStatus) {
    mk_ab_detectionStatus_noMotionDetected,
    mk_ab_detectionStatus_motionDetected,
    mk_ab_detectionStatus_all
};

typedef NS_ENUM(NSInteger, mk_ab_sensorSensitivity) {
    mk_ab_sensorSensitivity_low,
    mk_ab_sensorSensitivity_medium,
    mk_ab_sensorSensitivity_high,
    mk_ab_sensorSensitivity_all
};

typedef NS_ENUM(NSInteger, mk_ab_doorStatus) {
    mk_ab_doorStatus_close,
    mk_ab_doorStatus_open,
    mk_ab_doorStatus_all
};

typedef NS_ENUM(NSInteger, mk_ab_delayResponseStatus) {
    mk_ab_delayResponseStatus_low,
    mk_ab_delayResponseStatus_medium,
    mk_ab_delayResponseStatus_high,
    mk_ab_delayResponseStatus_all
};

typedef NS_ENUM(NSInteger, mk_ab_positioningSystem) {
    mk_ab_positioningSystem_GPS,
    mk_ab_positioningSystem_Beidou,
    mk_ab_positioningSystem_GPSAndBeidou
};

typedef NS_ENUM(NSInteger, mk_ab_PHYMode) {
    mk_ab_PHYMode_BLE4,                     //1M PHY (BLE 4.x)
    mk_ab_PHYMode_BLE5,                     //1M PHY (BLE 5)
    mk_ab_PHYMode_BLE4AndBLE5,              //1M PHY (BLE 4.x + BLE 5)
    mk_ab_PHYMode_CodedBLE5,                //Coded PHY(BLE 5)
};

typedef NS_ENUM(NSInteger, mk_ab_loraWanRegion) {
    mk_ab_loraWanRegionAS923,
    mk_ab_loraWanRegionAU915,
    mk_ab_loraWanRegionCN470,
    mk_ab_loraWanRegionCN779,
    mk_ab_loraWanRegionEU433,
    mk_ab_loraWanRegionEU868,
    mk_ab_loraWanRegionKR920,
    mk_ab_loraWanRegionIN865,
    mk_ab_loraWanRegionUS915,
    mk_ab_loraWanRegionRU864,
    mk_ab_loraWanRegionAS923_1,
    mk_ab_loraWanRegionAS923_2,
    mk_ab_loraWanRegionAS923_3,
    mk_ab_loraWanRegionAS923_4,
};

typedef NS_ENUM(NSInteger, mk_ab_loraWanModem) {
    mk_ab_loraWanModemABP,
    mk_ab_loraWanModemOTAA,
};

typedef NS_ENUM(NSInteger, mk_ab_loraWanMessageType) {
    mk_ab_loraWanUnconfirmMessage,          //Non-acknowledgement frame.
    mk_ab_loraWanConfirmMessage,            //Confirm the frame.
};

typedef NS_ENUM(NSInteger, mk_ab_txPower) {
    mk_ab_txPowerNeg40dBm,   //RadioTxPower:-40dBm
    mk_ab_txPowerNeg20dBm,   //-20dBm
    mk_ab_txPowerNeg16dBm,   //-16dBm
    mk_ab_txPowerNeg12dBm,   //-12dBm
    mk_ab_txPowerNeg8dBm,    //-8dBm
    mk_ab_txPowerNeg4dBm,    //-4dBm
    mk_ab_txPower0dBm,       //0dBm
    mk_ab_txPower2dBm,       //2dBm
    mk_ab_txPower3dBm,       //3dBm
    mk_ab_txPower4dBm,       //4dBm
    mk_ab_txPower5dBm,       //5dBm
    mk_ab_txPower6dBm,       //6dBm
    mk_ab_txPower7dBm,       //7dBm
    mk_ab_txPower8dBm,       //8dBm
};

typedef NS_ENUM(NSInteger, mk_ab_bluetoothFixMechanism) {
    mk_ab_bluetoothFixMechanism_timePriority,
    mk_ab_bluetoothFixMechanism_rssiPriority,
};

typedef NS_ENUM(NSInteger, mk_ab_gpsPositioningType) {
    mk_ab_gpsPositioningType_traditionalGpsModule,
    mk_ab_gpsPositioningType_loRaCloud
};

typedef NS_ENUM(NSInteger, mk_ab_networkPriority) {
    mk_ab_networkPriority_NBIOT,
    mk_ab_networkPriority_eMTC,
    mk_ab_networkPriority_NBIOTeMTC,
    mk_ab_networkPriority_eMTCNBIOT
};

typedef NS_ENUM(NSInteger, mk_ab_networkFormatter) {
    mk_ab_networkFormatter_json,
    mk_ab_networkFormatter_hex,
};

typedef NS_ENUM(NSInteger, mk_ab_connectMode) {
    mk_ab_connectMode_TCP,                                          //TCP
    mk_ab_connectMode_CASignedServerCertificate,                    //SSL.Do not verify the server certificate.
    mk_ab_connectMode_CACertificate,                                //SSL.Verify the server's certificate
    mk_ab_connectMode_SelfSignedCertificates,                       //SSL.Two-way authentication
};

//Quality of MQQT service
typedef NS_ENUM(NSInteger, mk_ab_mqttServerQosMode) {
    mk_ab_mqttQosLevelAtMostOnce,      //At most once. The message sender to find ways to send messages, but an accident and will not try again.
    mk_ab_mqttQosLevelAtLeastOnce,     //At least once.If the message receiver does not know or the message itself is lost, the message sender sends it again to ensure that the message receiver will receive at least one, and of course, duplicate the message.
    mk_ab_mqttQosLevelExactlyOnce,     //Exactly once.Ensuring this semantics will reduce concurrency or increase latency, but level 2 is most appropriate when losing or duplicating messages is unacceptable.
};

@protocol mk_ab_indicatorSettingsProtocol <NSObject>

@property (nonatomic, assign)BOOL deviceState;
@property (nonatomic, assign)BOOL lowPower;
@property (nonatomic, assign)BOOL charging;
@property (nonatomic, assign)BOOL fullCharge;
@property (nonatomic, assign)BOOL bluetoothConnection;
@property (nonatomic, assign)BOOL inFix;
@property (nonatomic, assign)BOOL fixSuccessful;
@property (nonatomic, assign)BOOL failToFix;
@property (nonatomic, assign)BOOL alert;
@property (nonatomic, assign)BOOL sos;
@property (nonatomic, assign)BOOL noSIMCardDetected;
@property (nonatomic, assign)BOOL joiningCellularNetwork;
@property (nonatomic, assign)BOOL cellularNetworkConnected;
@property (nonatomic, assign)BOOL mqttServerConnected;
@property (nonatomic, assign)BOOL otaUpdating;
@property (nonatomic, assign)BOOL otaSuccess;
@property (nonatomic, assign)BOOL otaFailed;

@end

@protocol mk_ab_timingModeReportingTimePointProtocol <NSObject>

/// 0~23
@property (nonatomic, assign)NSInteger hour;

/// 0:00   1:15   2:30   3:45
@property (nonatomic, assign)NSInteger minuteGear;

@end

@protocol mk_ab_motionModeEventsProtocol <NSObject>

@property (nonatomic, assign)BOOL notifyEventOnStart;

@property (nonatomic, assign)BOOL fixOnStart;

@property (nonatomic, assign)BOOL notifyEventInTrip;

@property (nonatomic, assign)BOOL fixInTrip;

@property (nonatomic, assign)BOOL notifyEventOnEnd;

@property (nonatomic, assign)BOOL fixOnEnd;

@property (nonatomic, assign)BOOL fixOnStationaryState;

@end

@protocol mk_ab_BLEFilterRawDataProtocol <NSObject>

/// The currently filtered data type, refer to the definition of different Bluetooth data types by the International Bluetooth Organization, 1 byte of hexadecimal data
@property (nonatomic, copy)NSString *dataType;

/// Data location to start filtering.
@property (nonatomic, assign)NSInteger minIndex;

/// Data location to end filtering.
@property (nonatomic, assign)NSInteger maxIndex;

/// The currently filtered content. If minIndex==0,maxIndex must be 0.The data length should be maxIndex-minIndex, if maxIndex=0&&minIndex==0, the item length is not checked whether it meets the requirements.MAX length:29 Bytes
@property (nonatomic, copy)NSString *rawData;

@end

#pragma mark ****************************************Delegate************************************************

@protocol mk_ab_centralManagerScanDelegate <NSObject>

/// Scan to new device.
/// @param deviceModel device
/*
 @{
 @"rssi":@(-55),
 @"peripheral":peripheral,
 @"deviceName":@"LW008-MT",
 
 @"deviceType":@"00",           //@"00":LR1110  @"10":L76
 @"txPower":@(-55),             //dBm
 @"deviceState":@"0",           //0 (Standby Mode), 1 (Timing Mode), 2 (Periodic Mode), 3 (Motion Mode)
 @"lowPower":@(lowPower),       //Whether the device is in a low battery state.
 @"needPassword":@(YES),
 @"idle":@(NO),               //Whether the device is idle.
 @"move":@(YES),               //Whether there is any movement from the last lora payload to the current broadcast moment (for example, 0 means no movement, 1 means movement).
 @"voltage":@"3.333",           //V
 @"macAddress":@"AA:BB:CC:DD:EE:FF",
 @"connectable":advDic[CBAdvertisementDataIsConnectable],
 }
 */
- (void)mk_ab_receiveDevice:(NSDictionary *)deviceModel;

@optional

/// Starts scanning equipment.
- (void)mk_ab_startScan;

/// Stops scanning equipment.
- (void)mk_ab_stopScan;

@end

@protocol mk_ab_storageDataDelegate <NSObject>

- (void)mk_ab_receiveStorageData:(NSString *)content;

@end


@protocol mk_ab_centralManagerLogDelegate <NSObject>

- (void)mk_ab_receiveLog:(NSString *)deviceLog;

@end
