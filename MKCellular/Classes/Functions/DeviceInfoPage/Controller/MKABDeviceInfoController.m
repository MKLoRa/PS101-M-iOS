//
//  MKABDeviceInfoController.m
//  MKCellular_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKABDeviceInfoController.h"

#import "MKABDeviceInfoModel.h"

#import "MKLoRaUpdateController.h"
#import "MKABUpdateModel.h"
#import "MKABSelftestController.h"
#import "MKLoRaDebuggerController.h"
#import "MKABDebuggerModel.h"

@interface MKABDeviceInfoController ()<UITableViewDelegate>

@end

@interface MKLoRaDeviceInfoController (MKSuperCall)
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
@end

@implementation MKABDeviceInfoController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKABDeviceInfoModel alloc] init];
        self.hideBatteryConsumption = YES;
    }
    return self;
}

#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.section == 1 && indexPath.row == 0) {
        //DFU
        MKLoRaUpdateController *vc = [[MKLoRaUpdateController alloc] init];
        MKABUpdateModel *updateModel = [[MKABUpdateModel alloc] init];
        vc.protocol = updateModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    if (indexPath.section == 6 && indexPath.row == 0) {
        //Debugger Mode
        MKLoRaDebuggerController *vc = [[MKLoRaDebuggerController alloc] init];
        MKABDebuggerModel *debuggerModel = [[MKABDebuggerModel alloc] init];
        debuggerModel.macAddress = self.protocol.macAddress;
        vc.protocol = debuggerModel;
        [self.navigationController pushViewController:vc animated:YES];
        return;
    }
    [super tableView:tableView didSelectRowAtIndexPath:indexPath];
}

#pragma mark - event method
- (void)handleTripleTap {
    MKABSelftestController *vc = [[MKABSelftestController alloc] init];
    [self.navigationController pushViewController:vc animated:YES];
}

@end
