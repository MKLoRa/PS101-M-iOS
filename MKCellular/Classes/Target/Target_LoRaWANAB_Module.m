//
//  Target_LoRaWANAB_Module.m
//  MKCellular_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "Target_LoRaWANab_Module.h"

#import "MKABScanController.h"

#import "MKLoRaAboutController.h"

#import "MKABAboutModel.h"

@implementation Target_LoRaWANAB_Module

/// 扫描页面
- (UIViewController *)Action_LoRaWANAB_Module_ScanController:(NSDictionary *)params {
    return [[MKABScanController alloc] init];
}

/// 关于页面
- (UIViewController *)Action_LoRaWANAB_Module_AboutController:(NSDictionary *)params {
    MKLoRaAboutController *vc = [[MKLoRaAboutController alloc] init];
    vc.protocol = [[MKABAboutModel alloc] init];
    return vc;
}

@end
