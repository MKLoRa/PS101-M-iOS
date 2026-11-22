//
//  MKABPeriodicModeModel.h
//  MKCellular_Example
//
//  Created by aa on 2023/6/30.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaPeriodicModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKABPeriodicModeModel : NSObject<MKLoRaPeriodicModePageProtocol>

@property (nonatomic, copy)NSArray<NSString *> *strategyDataList;
@property (nonatomic, copy)NSString *intervalPlaceholder;
@property (nonatomic, copy)NSString *intervalUnit;

@property (nonatomic, assign)NSInteger strategy;
@property (nonatomic, copy)NSString *interval;

@end

NS_ASSUME_NONNULL_END
