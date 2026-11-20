//
//  MKABStandbyModeModel.h
//  MKCellular_Example
//
//  Created by aa on 2023/6/30.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaStandbyModePageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKABStandbyModeModel : NSObject<MKLoRaStandbyModePageProtocol>

@property (nonatomic, assign)NSInteger strategy;

@end

NS_ASSUME_NONNULL_END
