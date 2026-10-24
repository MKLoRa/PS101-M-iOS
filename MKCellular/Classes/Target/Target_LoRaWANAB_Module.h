//
//  Target_LoRaWANAB_Module.h
//  MKCellular_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface Target_LoRaWANAB_Module : NSObject

/// 扫描页面
- (UIViewController *)Action_LoRaWANAB_Module_ScanController:(NSDictionary *)params;

/// 关于页面
- (UIViewController *)Action_LoRaWANAB_Module_AboutController:(NSDictionary *)params;

@end

NS_ASSUME_NONNULL_END
