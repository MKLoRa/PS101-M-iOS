
typedef NS_ENUM(NSInteger, mk_ab_taskOperationID) {
    mk_ab_defaultTaskOperationID,
    
#pragma mark - Read
    mk_ab_taskReadDeviceModelOperation,        //读取产品型号
    mk_ab_taskReadFirmwareOperation,           //读取固件版本
    mk_ab_taskReadHardwareOperation,           //读取硬件类型
    mk_ab_taskReadSoftwareOperation,           //读取软件版本
    mk_ab_taskReadManufacturerOperation,       //读取厂商信息
    mk_ab_taskReadDeviceTypeOperation,         //读取产品类型
    
#pragma mark - 系统参数读取
    mk_ab_taskReadTimeZoneOperation,            //读取时区
    mk_ab_taskReadMacAddressOperation,              //读取mac地址
    mk_ab_taskReadSelftestStatusOperation,          //读取自检故障原因
    mk_ab_taskReadPCBAStatusOperation,              //读取产测状态
    mk_ab_taskReadBatteryVoltageOperation,          //读取电池电量
    mk_ab_taskReadWorkModeOperation,            //读取工作模式
    mk_ab_taskReadShutdownPayloadStatusOperation,   //读取关机信息上报状态
    mk_ab_taskReadOffByButtonOperation,             //读取按键关机功能开关
    mk_ab_taskReadLowPowerPayloadStatusOperation,   //读取低电触发心跳开关状态
    mk_ab_taskReadLowPowerPromptOperation,          //读取低电百分比
    mk_ab_taskReadHeartbeatIntervalOperation,   //读取设备心跳间隔
    mk_ab_taskReadThreeAxisWakeupConditionsOperation,       //读取三轴唤醒条件
    mk_ab_taskReadThreeAxisMotionParametersOperation,       //读取运动检测判断条件
    mk_ab_taskReadBuzzerSoundTypeOperation,         //读取蜂鸣器声效选择
    mk_ab_taskReadVibrationIntensityOperation,      //读取马达震动强度
    mk_ab_taskReadMotorStateOperation,              //读取马达异常状态
    mk_ab_taskReadIndicatorSettingsOperation,   //读取指示灯开关状态
    mk_ab_taskReadAutoPowerOnOperation,             //读取充电自动开机开关
    mk_ab_taskReadNetworkStatusOperation,           //读取网络状态
    mk_ab_taskReadMQTTStatusOperation,              //读取MQTT连接状态
    mk_ab_taskReadNtpUrlOperation,                  //读取NTP服务器
    mk_ab_taskReadNtpSyncIntervalOperation,         //读取NTP同步时间间隔
    mk_ab_taskReadContinuityTransferFunctionStatusOperation,        //读取盲区续传开关状态
    mk_ab_taskReadICCIDOperation,                   //读取SIM卡 ICCID
    
#pragma mark - 蓝牙参数读取
    mk_ab_taskReadConnectationNeedPasswordOperation,    //读取连接是否需要密码
    mk_ab_taskReadPasswordOperation,                    //读取连接密码
    mk_ab_taskReadBroadcastTimeoutOperation,            //读取蓝牙广播超时时间
    mk_ab_taskReadTxPowerOperation,                     //读取蓝牙TX Power
    mk_ab_taskReadDeviceNameOperation,                  //读取广播名称
    mk_ab_taskReadAdvIntervalOperation,                 //读取广播间隔
    
#pragma mark - 模式相关参数读取
    mk_ab_taskReadStandbyModePositioningStrategyOperation,          //读取待机模式定位策略
    mk_ab_taskReadPeriodicModePositioningStrategyOperation,         //读取定期模式定位策略
    mk_ab_taskReadPeriodicModeReportIntervalOperation,              //读取定期模式上报间隔
    mk_ab_taskReadTimingModePositioningStrategyOperation,           //读取定时模式定位策略
    mk_ab_taskReadTimingModeReportingTimePointOperation,            //读取定时模式时间点
    mk_ab_taskReadMotionModeEventsOperation,                        //读取运动模式事件
    mk_ab_taskReadMotionModePosStrategyOnStartOperation,            //读取运动开始定位策略
    mk_ab_taskReadMotionModeReportIntervalInTripOperation,          //读取运动中定位间隔
    mk_ab_taskReadMotionModePosStrategyInTripOperation,             //读取运动中定位策略
    mk_ab_taskReadMotionModeTripEndTimeoutOperation,                //读取运动结束判断时间
    mk_ab_taskReadMotionModeNumberOfFixOnEndOperation,              //读取运动结束定位次数
    mk_ab_taskReadMotionModeReportIntervalOnEndOperation,           //读取运动结束定位间隔
    mk_ab_taskReadMotionModePosStrategyOnEndOperation,              //读取运动结束定位策略
    mk_ab_taskReadMotionModePosStrategyOnStationaryOperation,       //读取静止状态下的定位策略
    mk_ab_taskReadMotionModeReportIntervalOnStationaryOperation,    //读取静止状态下的定位间隔
    
#pragma mark - 蓝牙扫描过滤参数读取
    mk_ab_taskReadScanningPHYTypeOperation,             //读取蓝牙扫描PHY选择
    mk_ab_taskReadRssiFilterValueOperation,             //读取RSSI过滤规则
    mk_ab_taskReadFilterRelationshipOperation,          //读取广播内容过滤逻辑
    mk_ab_taskReadFilterByMacPreciseMatchOperation, //读取精准过滤MAC开关
    mk_ab_taskReadFilterByMacReverseFilterOperation,    //读取反向过滤MAC开关
    mk_ab_taskReadFilterMACAddressListOperation,        //读取MAC过滤列表
    mk_ab_taskReadFilterByAdvNamePreciseMatchOperation, //读取精准过滤ADV Name开关
    mk_ab_taskReadFilterByAdvNameReverseFilterOperation,    //读取反向过滤ADV Name开关
    mk_ab_taskReadFilterAdvNameListOperation,           //读取ADV Name过滤列表
    mk_ab_taskReadFilterTypeStatusOperation,            //读取过滤设备类型开关
    mk_ab_taskReadFilterByBeaconStatusOperation,        //读取iBeacon类型过滤开关
    mk_ab_taskReadFilterByBeaconMajorRangeOperation,    //读取iBeacon类型Major范围
    mk_ab_taskReadFilterByBeaconMinorRangeOperation,    //读取iBeacon类型Minor范围
    mk_ab_taskReadFilterByBeaconUUIDOperation,          //读取iBeacon类型UUID
    mk_ab_taskReadFilterByUIDStatusOperation,                //读取UID类型过滤开关
    mk_ab_taskReadFilterByUIDNamespaceIDOperation,           //读取UID类型过滤的Namespace ID
    mk_ab_taskReadFilterByUIDInstanceIDOperation,            //读取UID类型过滤的Instance ID
    mk_ab_taskReadFilterByURLStatusOperation,               //读取URL类型过滤开关
    mk_ab_taskReadFilterByURLContentOperation,              //读取URL过滤的内容
    mk_ab_taskReadFilterByTLMStatusOperation,               //读取TLM过滤开关
    mk_ab_taskReadFilterByTLMVersionOperation,              //读取TLM过滤类型
    mk_ab_taskReadFilterByBXPBeaconStatusOperation,      //读取BXP-iBeacon类型过滤开关
    mk_ab_taskReadFilterByBXPBeaconMajorRangeOperation,    //读取BXP-iBeacon类型Major范围
    mk_ab_taskReadFilterByBXPBeaconMinorRangeOperation,    //读取BXP-iBeacon类型Minor范围
    mk_ab_taskReadFilterByBXPBeaconUUIDOperation,          //读取BXP-iBeacon类型UUID
    mk_ab_taskReadBXPButtonFilterStatusOperation,           //读取BXP-Button过滤条件开关
    mk_ab_taskReadBXPButtonAlarmFilterStatusOperation,      //读取BXP-Button报警过滤开关
    mk_ab_taskReadFilterByBXPTagIDStatusOperation,         //读取BXP-TagID类型开关
    mk_ab_taskReadPreciseMatchTagIDStatusOperation,        //读取BXP-TagID类型精准过滤tagID开关
    mk_ab_taskReadReverseFilterTagIDStatusOperation,    //读取读取BXP-TagID类型反向过滤tagID开关
    mk_ab_taskReadFilterBXPTagIDListOperation,             //读取BXP-TagID过滤规则
    mk_ab_taskReadFilterByPirStatusOperation,           //读取PIR过滤开关
    mk_ab_taskReadFilterByPirDetectionStatusOperation,  //读取PIR设备过滤sensor_detection_status
    mk_ab_taskReadFilterByPirSensorSensitivityOperation,    //读取PIR设备过滤sensor_sensitivity
    mk_ab_taskReadFilterByPirDoorStatusOperation,           //读取PIR设备过滤door_status
    mk_ab_taskReadFilterByPirDelayResponseStatusOperation,  //读取PIR设备过滤delay_response_status
    mk_ab_taskReadFilterByPirMajorRangeOperation,           //读取PIR设备Major过滤范围
    mk_ab_taskReadFilterByPirMinorRangeOperation,           //读取PIR设备Minor过滤范围
    mk_ab_taskReadFilterByOtherStatusOperation,         //读取Other过滤条件开关
    mk_ab_taskReadFilterByOtherRelationshipOperation,   //读取Other过滤条件的逻辑关系
    mk_ab_taskReadFilterByOtherConditionsOperation,     //读取Other的过滤条件列表
    
#pragma mark - WIFI扫描过滤参数
    mk_ab_taskReadWifiRssiFilterOperation,              //WIFI扫描RSSI过滤规则
    
#pragma mark - 定位参数读取
    mk_ab_taskReadWifiFixMechanismOperation,    //读取WIFI定位机制
    mk_ab_taskReadWifiPositioningTimeoutOperation,  //读取WIFI扫描超时时间
    mk_ab_taskReadWifiNumberOfBSSIDOperation,       //读取WIFI定位成功BSSID数量
    mk_ab_taskReadBluetoothFixMechanismOperation,           //读取蓝牙定位机制选择
    mk_ab_taskReadBlePositioningTimeoutOperation,   //读取蓝牙定位超时时间
    mk_ab_taskReadBlePositioningNumberOfMacOperation,   //读取蓝牙定位成功MAC数量
    mk_ab_taskReadLCPositioningTimeoutOperation,        //读取GPS定位超时时间(L76C)
    mk_ab_taskReadLCPDOPOperation,                      //读取GPSPDOP配置(L76C)
    
#pragma mark - 网络通信参数
    mk_ab_taskReadNetworkApnUsernameOperation,          //读取APN Username
    mk_ab_taskReadNetworkApnPasswordOperation,          //读取APN Password
    mk_ab_taskReadNetworkApnOperation,                  //读取APN
    mk_ab_taskReadNetworkPriorityOperation,             //读取网络制式
    mk_ab_taskReadNetworkFormatterOperation,             //读取通信数据格式
    mk_ab_taskReadNetworkReconnetIntervalOperation,     //读取网络重连间隔
    mk_ab_taskReadIMEIOperation,                        //读取IMEI
    
#pragma mark - MQTT Params
    mk_ab_taskReadServerHostOperation,          //读取MQTT服务器域名
    mk_ab_taskReadServerPortOperation,          //读取MQTT服务器端口
    mk_ab_taskReadServerUserNameOperation,      //读取服务器登录用户名
    mk_ab_taskReadServerPasswordOperation,      //读取服务器登录密码
    mk_ab_taskReadServerCleanSessionOperation,  //读取MQTT Clean Session
    mk_ab_taskReadClientIDOperation,            //读取Client ID
    mk_ab_taskReadServerKeepAliveOperation,     //读取MQTT KeepAlive
    mk_ab_taskReadServerQosOperation,           //读取MQTT Qos
    mk_ab_taskReadSubscibeTopicOperation,       //读取Subscribe topic
    mk_ab_taskReadPublishTopicOperation,        //读取Publish topic
    mk_ab_taskReadLWTStatusOperation,           //读取LWT开关状态
    mk_ab_taskReadLWTQosOperation,              //读取LWT Qos
    mk_ab_taskReadLWTRetainOperation,           //读取LWT Retain
    mk_ab_taskReadLWTTopicOperation,            //读取LWT topic
    mk_ab_taskReadLWTPayloadOperation,          //读取LWT Payload
    mk_ab_taskReadConnectModeOperation,         //读取MTQQ服务器通信加密方式
    
#pragma mark - 设备控制参数配置
    mk_ab_taskPowerOffOperation,                        //关机
    mk_ab_taskRestartDeviceOperation,                   //配置设备重新入网
    mk_ab_taskFactoryResetOperation,                    //设备恢复出厂设置
    mk_ab_taskConfigDeviceTimeOperation,                //配置时间戳
    mk_ab_taskConfigTimeZoneOperation,                  //配置时区
    mk_ab_taskConfigWorkModeOperation,                  //配置工作模式
    mk_ab_taskConfigShutdownPayloadStatusOperation,     //配置关机信息上报状态
    mk_ab_taskConfigOFFByButtonOperation,               //配置按键关机开关状态
    mk_ab_taskConfigLowPowerPayloadStatusOperation,     //配置低电触发心跳开关状态
    mk_ab_taskConfigLowPowerPromptOperation,            //配置低电百分比
    mk_ab_taskConfigHeartbeatIntervalOperation,         //配置设备心跳间隔
    mk_ab_taskConfigThreeAxisWakeupConditionsOperation,         //配置三轴唤醒条件
    mk_ab_taskConfigThreeAxisMotionParametersOperation,         //配置运动检测判断
    mk_ab_taskConfigBuzzerSoundTypeOperation,           //配置蜂鸣器声效选择
    mk_ab_taskConfigVibrationIntensityOperation,        //配置马达震动强度
    mk_ab_taskResetMotorStateOperation,                 //清除马达异常状态
    mk_ab_taskConfigIndicatorSettingsOperation,         //配置指示灯开关状态
    mk_ab_taskConfigAutoPowerOnOperation,               //配置充电自动开机开关
    mk_ab_taskConfigNtpUrlOperation,                    //配置NTP服务器
    mk_ab_taskConfigNtpSyncIntervalOperation,           //配置NTP同步时间间隔
    mk_ab_taskConfigContinuityTransferFunctionStatusOperation,  //配置盲区续传开关
    
#pragma mark - 蓝牙参数配置
    mk_ab_taskConfigNeedPasswordOperation,              //配置是否需要连接密码
    mk_ab_taskConfigPasswordOperation,                  //配置连接密码
    mk_ab_taskConfigBroadcastTimeoutOperation,          //配置蓝牙广播超时时间
    mk_ab_taskConfigTxPowerOperation,                   //配置蓝牙TX Power
    mk_ab_taskConfigDeviceNameOperation,                //配置蓝牙广播名称
    mk_ab_taskConfigAdvIntervalOperation,               //配置蓝牙广播间隔
    
#pragma mark - 配置模式相关参数
    mk_ab_taskConfigStandbyModePositioningStrategyOperation,        //配置待机模式定位策略
    mk_ab_taskConfigPeriodicModePositioningStrategyOperation,       //配置定期模式定位策略
    mk_ab_taskConfigPeriodicModeReportIntervalOperation,            //配置定期模式上报间隔
    mk_ab_taskConfigTimingModePositioningStrategyOperation,         //配置定时模式定位策略
    mk_ab_taskConfigTimingModeReportingTimePointOperation,          //配置定时模式时间点
    mk_ab_taskConfigMotionModeEventsOperation,                      //配置运动模式事件
    mk_ab_taskConfigMotionModePosStrategyOnStartOperation,          //配置运动开始定位策略
    mk_ab_taskConfigMotionModeReportIntervalInTripOperation,        //配置运动中定位间隔
    mk_ab_taskConfigMotionModePosStrategyInTripOperation,           //配置运动中定位策略
    mk_ab_taskConfigMotionModeTripEndTimeoutOperation,              //配置运动结束判断时间
    mk_ab_taskConfigMotionModeNumberOfFixOnEndOperation,            //配置运动结束定位次数
    mk_ab_taskConfigMotionModeReportIntervalOnEndOperation,         //配置运动结束定位间隔
    mk_ab_taskConfigMotionModePosStrategyOnEndOperation,            //配置运动结束定位策略
    mk_ab_taskConfigMotionModePosStrategyOnStationaryOperation,     //配置静止状态下的定位策略
    mk_ab_taskConfigMotionModeReportIntervalOnStationaryOperation,  //配置静止状态下的定位间隔
    
    
#pragma mark - 蓝牙扫描过滤参数配置
    mk_ab_taskConfigScanningPHYTypeOperation,           //配置蓝牙扫描PHY选择
    mk_ab_taskConfigRssiFilterValueOperation,           //配置rssi过滤规则
    mk_ab_taskConfigFilterRelationshipOperation,        //配置广播内容过滤逻辑
    mk_ab_taskConfigFilterByMacPreciseMatchOperation,   //配置精准过滤MAC开关
    mk_ab_taskConfigFilterByMacReverseFilterOperation,  //配置反向过滤MAC开关
    mk_ab_taskConfigFilterMACAddressListOperation,      //配置MAC过滤规则
    mk_ab_taskConfigFilterByAdvNamePreciseMatchOperation,   //配置精准过滤Adv Name开关
    mk_ab_taskConfigFilterByAdvNameReverseFilterOperation,  //配置反向过滤Adv Name开关
    mk_ab_taskConfigFilterAdvNameListOperation,             //配置Adv Name过滤规则
    mk_ab_taskConfigFilterByBeaconStatusOperation,          //配置iBeacon类型过滤开关
    mk_ab_taskConfigFilterByBeaconMajorOperation,           //配置iBeacon类型过滤的Major范围
    mk_ab_taskConfigFilterByBeaconMinorOperation,           //配置iBeacon类型过滤的Minor范围
    mk_ab_taskConfigFilterByBeaconUUIDOperation,            //配置iBeacon类型过滤的UUID
    mk_ab_taskConfigFilterByUIDStatusOperation,                 //配置UID类型过滤的开关状态
    mk_ab_taskConfigFilterByUIDNamespaceIDOperation,            //配置UID类型过滤的Namespace ID
    mk_ab_taskConfigFilterByUIDInstanceIDOperation,             //配置UID类型过滤的Instance ID
    mk_ab_taskConfigFilterByURLStatusOperation,                 //配置URL类型过滤的开关状态
    mk_ab_taskConfigFilterByURLContentOperation,                //配置URL类型过滤的内容
    mk_ab_taskConfigFilterByTLMStatusOperation,                 //配置TLM过滤开关
    mk_ab_taskConfigFilterByTLMVersionOperation,                //配置TLM过滤数据类型
    mk_ab_taskConfigFilterByBXPBeaconStatusOperation,          //配置BXP-iBeacon类型过滤开关
    mk_ab_taskConfigFilterByBXPBeaconMajorOperation,           //配置BXP-iBeacon类型过滤的Major范围
    mk_ab_taskConfigFilterByBXPBeaconMinorOperation,           //配置BXP-iBeacon类型过滤的Minor范围
    mk_ab_taskConfigFilterByBXPBeaconUUIDOperation,            //配置BXP-iBeacon类型过滤的UUID
    mk_ab_taskConfigFilterByBXPDeviceInfoStatusOperation,       //配置BXP-DeviceInfo过滤开关
    mk_ab_taskConfigBXPAccFilterStatusOperation,            //配置BeaconX Pro-ACC设备过滤开关
    mk_ab_taskConfigBXPTHFilterStatusOperation,             //配置BeaconX Pro-TH设备过滤开关
    mk_ab_taskConfigFilterByBXPButtonStatusOperation,           //配置BXP-Button过滤开关
    mk_ab_taskConfigFilterByBXPButtonAlarmStatusOperation,      //配置BXP-Button类型过滤内容
    mk_ab_taskConfigFilterByBXPTagIDStatusOperation,            //配置BXP-TagID类型过滤开关
    mk_ab_taskConfigPreciseMatchTagIDStatusOperation,           //配置BXP-TagID类型精准过滤Tag-ID开关
    mk_ab_taskConfigReverseFilterTagIDStatusOperation,          //配置BXP-TagID类型反向过滤Tag-ID开关
    mk_ab_taskConfigFilterBXPTagIDListOperation,                //配置BXP-TagID过滤规则
    mk_ab_taskConfigFilterByPirStatusOperation,             //配置PIR设备过滤开关
    mk_ab_taskConfigFilterByPirDetectionStatusOperation,    //配置PIR设备过滤sensor_detection_status
    mk_ab_taskConfigFilterByPirSensorSensitivityOperation,  //配置PIR设备过滤sensor_sensitivity
    mk_ab_taskConfigFilterByPirDoorStatusOperation,         //配置PIR设备过滤door_status
    mk_ab_taskConfigFilterByPirDelayResponseStatusOperation,    //配置PIR设备过滤delay_response_status
    mk_ab_taskConfigFilterByPirMajorOperation,                  //配置PIR设备Major过滤范围
    mk_ab_taskConfigFilterByPirMinorOperation,                  //配置PIR设备Minor过滤范围
    mk_ab_taskConfigFilterByOtherStatusOperation,           //配置Other过滤关系开关
    mk_ab_taskConfigFilterByOtherRelationshipOperation,     //配置Other过滤条件逻辑关系
    mk_ab_taskConfigFilterByOtherConditionsOperation,       //配置Other过滤条件列表
    
#pragma mark - WIFI扫描过滤参数
    mk_ab_taskConfigWifiRssiFilterOperation,                //配置wifi RSSI过滤规则

#pragma mark - 定位参数配置
    mk_ab_taskConfigLCPositioningTimeoutOperation,          //配置GPS定位超时时间(L76C)
    mk_ab_taskConfigLCPDOPOperation,                        //配置PDOP(L76C)
    
    
    mk_ab_taskConfigWifiFixMechanismOperation,          //配置wifi定位机制
    mk_ab_taskConfigWifiPositioningTimeoutOperation,    //配置WIFI扫描超时时间
    mk_ab_taskConfigWifiNumberOfBSSIDOperation,         //配置WIFI定位成功BSSID数量
    mk_ab_taskConfigBluetoothFixMechanismOperation,             //配置蓝牙定位机制
    mk_ab_taskConfigBlePositioningTimeoutOperation,     //配置蓝牙定位超时时间
    mk_ab_taskConfigBlePositioningNumberOfMacOperation,     //配置蓝牙定位mac数量
    
#pragma mark - 网络通信参数
    mk_ab_taskConfigNetworkApnUsernameOperation,        //配置APN Username
    mk_ab_taskConfigNetworkApnPasswordOperation,        //配置APN Password
    mk_ab_taskConfigNetworkApnOperation,                //配置APN
    mk_ab_taskConfigNetworkPriorityOperation,           //配置网络制式
    mk_ab_taskConfigNetworkFormatterOperation,          //配置通信数据格式
    mk_ab_taskConfigNetworkReconnetIntervalOperation,   //配置网络重连间隔
    
#pragma mark - MQTT Params
    mk_ab_taskConfigServerHostOperation,        //配置MQTT服务器域名
    mk_ab_taskConfigServerPortOperation,        //配置MQTT服务器端口
    mk_ab_taskConfigServerUserNameOperation,        //配置服务器的登录用户名
    mk_ab_taskConfigServerPasswordOperation,        //配置服务器的登录密码
    mk_ab_taskConfigServerCleanSessionOperation,    //配置MQTT Clean Session
    mk_ab_taskConfigClientIDOperation,              //配置ClientID
    mk_ab_taskConfigServerKeepAliveOperation,       //配置MQTT KeepAlive
    mk_ab_taskConfigServerQosOperation,             //配置MQTT Qos
    mk_ab_taskConfigSubscibeTopicOperation,         //配置Subscribe topic
    mk_ab_taskConfigPublishTopicOperation,          //配置Publish topic
    mk_ab_taskConfigLWTStatusOperation,             //配置LWT开关
    mk_ab_taskConfigLWTQosOperation,                //配置LWT Qos
    mk_ab_taskConfigLWTRetainOperation,             //配置LWT Retain
    mk_ab_taskConfigLWTTopicOperation,              //配置LWT topic
    mk_ab_taskConfigLWTPayloadOperation,            //配置LWT payload
    mk_ab_taskConfigConnectModeOperation,           //配置MTQQ服务器通信加密方式
    mk_ab_taskConfigCAFileOperation,                //配置CA证书
    mk_ab_taskConfigClientCertOperation,            //配置设备证书
    mk_ab_taskConfigClientPrivateKeyOperation,      //配置私钥
    
#pragma mark - 密码特征
    mk_ab_connectPasswordOperation,             //连接设备时候发送密码
    
#pragma mark - 辅助功能读取
    mk_ab_taskReadDownlinkPositioningStrategyOperation,     //读取下行请求定位策略
    mk_ab_taskReadManDownDetectionOperation,                //读取闲置功能使能
    mk_ab_taskReadManDownPositioningStrategyOperation,      //读取ManDown定位策略
    mk_ab_taskReadManDownDetectionTimeoutOperation,         //读取ManDown检测超时时间
    mk_ab_taskReadManDownReportIntervalOperation,           //读取ManDown定位数据上报间隔
    mk_ab_taskReadAlarmTypeOperation,                       //读取报警类型选择
    mk_ab_taskReadExitAlarmTypeTimeOperation,               //读取退出报警按键时长
    mk_ab_taskReadAlertAlarmTriggerModeOperation,           //读取Alert报警触发按键模式
    mk_ab_taskReadAlertAlarmPositioningStrategyOperation,   //读取Alert报警定位策略
    mk_ab_taskReadAlertAlarmNotifyStatusOperation,          //读取Alert报警事件通知
    mk_ab_taskReadSosAlarmTriggerModeOperation,             //读取SOS报警触发按键模式
    mk_ab_taskReadSosAlarmPositioningStrategyOperation,     //读取SOS报警定位策略
    mk_ab_taskReadSosAlarmReportIntervalOperation,          //读取SOS报警数据上报间隔
    mk_ab_taskReadSosAlarmNotifyStatusOperation,            //读取SOS报警事件通知
    mk_ab_taskReadAxisDataReportIntervalOperation,          //读取三轴数据上报间隔
    mk_ab_taskReadAxisDataReportStatusOperation,            //读取三轴数据上报开关
    
    
#pragma mark - 辅助功能配置
    mk_ab_taskConfigDownlinkPositioningStrategyOperation,  //配置下行请求定位策略
    mk_ab_taskConfigManDownDetectionStatusOperation,            //配置闲置功能使能
    mk_ab_taskConfigManDownPositioningStrategyOperation,        //配置ManDown定位策略
    mk_ab_taskConfigManDownDetectionTimeoutOperation,           //配置ManDown检测超时时间
    mk_ab_taskConfigManDownReportIntervalOperation,             //配置ManDown定位数据上报间隔
    mk_ab_taskConfigAlarmTypeOperation,                         //配置报警类型选择
    mk_ab_taskConfigExitAlarmTypeTimeOperation,                 //配置退出报警按键
    mk_ab_taskConfigAlertAlarmTriggerModeOperation,             //配置Alert报警触发按键模式
    mk_ab_taskConfigAlertAlarmPositioningStrategyOperation,     //配置Alert报警定位策略
    mk_ab_taskConfigAlertAlarmNotifyEventOperation,             //配置Alert报警事件通知
    mk_ab_taskConfigSosAlarmTriggerModeOperation,               //配置SOS报警触发按键模式
    mk_ab_taskConfigSosAlarmPositioningStrategyOperation,       //配置SOS报警定位策略
    mk_ab_taskConfigSosAlarmReportIntervalOperation,            //配置SOS报警定位数据上报间隔
    mk_ab_taskConfigSosAlarmNotifyEventOperation,               //配置SOS报警事件通知
    mk_ab_taskConfigAxisDataReportIntervalOperation,            //配置三轴数据上报间隔
    mk_ab_taskConfigAxisDataReportStatusOperation,              //配置三轴数据上报开关
    
#pragma mark - 存储数据协议
    mk_ab_taskReadNumberOfDaysStoredDataOperation,      //读取多少天本地存储的数据
    mk_ab_taskClearAllDatasOperation,                   //清除存储的所有数据
    mk_ab_taskPauseSendLocalDataOperation,              //暂停/恢复数据传输
};
