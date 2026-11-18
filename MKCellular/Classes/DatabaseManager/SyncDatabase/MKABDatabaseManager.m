//
//  MKABDatabaseManager.m
//

#import "MKABDatabaseManager.h"

@implementation MKABDatabaseManager

+ (NSString *)databaseName {
    return @"LoRaWANMTDB";
}

+ (NSString *)tableName {
    return @"LoRaWANMTTable";
}

@end
