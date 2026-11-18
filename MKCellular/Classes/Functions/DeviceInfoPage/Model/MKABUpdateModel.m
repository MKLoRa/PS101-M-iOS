#import "MKABUpdateModel.h"

#import "MKABCentralManager.h"

@implementation MKABUpdateModel

- (BOOL)mk_lora_update_useDFUWapper {
    return NO;
}

- (CBPeripheral *)mk_lora_update_peripheral {
    return [MKABCentralManager shared].peripheral;
}

- (NSString *)mk_lora_update_startDfuNotificationName {
    return @"mk_ab_startDfuProcessNotification";
}

- (void)mk_lora_update_centralManagerDealloc {
    [MKABCentralManager sharedDealloc];
}

- (void)mk_lora_update_cleanUpAfterUpdate {
    [MKABCentralManager sharedDealloc];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"mk_ab_centralDeallocNotification" object:nil];
}

@end
