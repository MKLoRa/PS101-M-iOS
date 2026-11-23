//
//  MKABSynDataModel.m
//  MKCellular
//
//  Created by Trae on 2026/11/23.
//

#import "MKABSynDataModel.h"

#import "MKMacroDefines.h"

#import "MKBLEBaseSDKAdopter.h"

#import "MKLoRaSyncDatabaseManager.h"

#import "MKABInterface.h"
#import "MKABInterface+MKABConfig.h"
#import "MKABCentralManager.h"

@interface MKABSynDataModel ()<mk_ab_storageDataDelegate>

@property (nonatomic, copy)void (^receiveHandler)(NSString *content);

@property (nonatomic, strong)NSDateFormatter *formatter;

@end

@implementation MKABSynDataModel

#pragma mark - MKLoRaSynDataPageProtocol
- (void)readNumberOfDaysStoredData:(NSInteger)days
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKABInterface ab_readNumberOfDaysStoredData:days sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)pauseSendLocalData:(BOOL)pause
                  sucBlock:(void (^)(void))sucBlock
               failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKABInterface ab_pauseSendLocalData:pause sucBlock:sucBlock failedBlock:failedBlock];
}

- (void)clearAllDatasWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKABInterface ab_clearAllDatasWithSucBlock:sucBlock failedBlock:failedBlock];
}

- (void)startReceiveStorageDataWithHandler:(void (^)(NSString * _Nonnull content))handler {
    self.receiveHandler = handler;
    [[MKABCentralManager shared] notifyStorageData:YES];
    [MKABCentralManager shared].dataDelegate = self;
}

- (void)stopReceiveStorageData {
    [[MKABCentralManager shared] notifyStorageData:NO];
}

- (void)keepAlive {
    [MKABInterface ab_readThreeAxisWakeupConditionsWithSucBlock:nil failedBlock:nil];
}

- (NSDictionary *)parseSynDataSummary:(NSString *)content {
    NSInteger number = [MKBLEBaseSDKAdopter getDecimalWithHex:content range:NSMakeRange(8, 2)];
    NSString *totalSum = [MKBLEBaseSDKAdopter getDecimalStringWithHex:content range:NSMakeRange(10, 4)];
    return @{
        @"dataNumber": @(number),
        @"totalSum": SafeStr(totalSum),
    };
}

- (NSArray<NSDictionary *> *)parseSynDataContent:(NSString *)content {
    content = [content substringFromIndex:10];
    
    NSInteger index = 0;
    NSMutableArray *dataList = [NSMutableArray array];
    NSString *date = [self.formatter stringFromDate:[NSDate date]];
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
        NSDictionary *dic = @{
            @"date":date,
            @"rawData":subContent,
        };
        [dataList addObject:dic];
    }
    return dataList;
}

#pragma mark - 本地缓存
- (void)readLocalDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaSyncDatabaseManager readDataListWithDatabaseName:@"LoRaWANMTDB"
                                                  tableName:@"LoRaWANMTTable"
                                                   sucBlock:sucBlock
                                                failedBlock:failedBlock];
}

- (BOOL)clearLocalData {
    return [MKLoRaSyncDatabaseManager clearDataTableWithDatabaseName:@"LoRaWANMTDB"
                                                           tableName:@"LoRaWANMTTable"];
}

- (void)saveLocalDataList:(NSArray<NSDictionary *> *)dataList
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError * _Nonnull error))failedBlock {
    [MKLoRaSyncDatabaseManager insertDataList:dataList
                                 databaseName:@"LoRaWANMTDB"
                                    tableName:@"LoRaWANMTTable"
                                     sucBlock:sucBlock
                                  failedBlock:failedBlock];
}

#pragma mark - 页面配置
- (NSString *)synDataPageTitle {
    return @"Local Data Sync";
}

- (NSString *)synDataPageExportFileName {
    return @"LoRaWAN-MT Data.txt";
}

- (NSString *)synDataPageDaysKey {
    return @"ab_readRecordDataDayNumKey";
}

- (NSString *)synDataPageTotalSumKey {
    return @"ab_recordDataTotalSumKey";
}

- (BOOL)synDataPageShowMacAddress {
    return NO;
}

- (BOOL)synDataPageShowRSSI {
    return NO;
}

- (BOOL)synDataPageShowDeviceType {
    return NO;
}

- (BOOL)synDataPageExportDetail {
    return NO;
}

- (BOOL)synDataPagePauseOnBack {
    return YES;
}

- (UIImage *)synDataPageIcon:(MKLoRaSynDataPageIconType)type {
    switch (type) {
        case MKLoRaSynDataPageIconTypeSyncEnable:
            return LOADICON(@"MKCellular", @"MKABSynDataModel", @"ab_sync_enableIcon.png");
        case MKLoRaSynDataPageIconTypeSyncDisable:
            return LOADICON(@"MKCellular", @"MKABSynDataModel", @"ab_sync_disableIcon.png");
        case MKLoRaSynDataPageIconTypeDeleteEnable:
            return LOADICON(@"MKCellular", @"MKABSynDataModel", @"ab_delete_enableIcon.png");
        case MKLoRaSynDataPageIconTypeDeleteDisable:
            return LOADICON(@"MKCellular", @"MKABSynDataModel", @"ab_delete_disableIcon.png");
        case MKLoRaSynDataPageIconTypeExportEnable:
            return LOADICON(@"MKCellular", @"MKABSynDataModel", @"ab_export_enableIcon.png");
        case MKLoRaSynDataPageIconTypeExportDisable:
            return LOADICON(@"MKCellular", @"MKABSynDataModel", @"ab_export_disableIcon.png");
        default:
            return nil;
    }
}

#pragma mark - mk_ab_storageDataDelegate
- (void)mk_ab_receiveStorageData:(NSString *)content {
    if (self.receiveHandler) {
        self.receiveHandler(content);
    }
}

#pragma mark - getter
- (NSDateFormatter *)formatter {
    if (!_formatter) {
        _formatter = [[NSDateFormatter alloc] init];
        _formatter.dateFormat = @"YYYY/MM/dd hh:mm:ss";
    }
    return _formatter;
}

@end
