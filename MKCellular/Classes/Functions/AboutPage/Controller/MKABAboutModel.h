//
//  MKABAboutModel.h
//  MKCellular_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "MKLoRaAboutPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKABAboutModel : NSObject <MKLoRaAboutPageProtocol>

@property (nonatomic, copy) NSString *appName;

@property (nonatomic, copy) NSString *firmwareLabel;

@end

NS_ASSUME_NONNULL_END
