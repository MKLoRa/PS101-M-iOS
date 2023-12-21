//
//  MKABNetworkPageModel.h
//  MKCellular_Example
//
//  Created by aa on 2023/11/1.
//  Copyright © 2023 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABNetworkPageModel : NSObject

@property (nonatomic, copy)NSString *cellularStatus;

@property (nonatomic, copy)NSString *mqttStatus;

@property (nonatomic, copy)NSString *interval;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

- (void)configDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
