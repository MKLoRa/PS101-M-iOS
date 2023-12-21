//
//  MKABSelftestModel.h
//  MKCellular_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABSelftestModel : NSObject

@property (nonatomic, copy)NSString *acceData;

@property (nonatomic, copy)NSString *flash;

@property (nonatomic, copy)NSString *l76c;

@property (nonatomic, copy)NSString *wifi;

@property (nonatomic, copy)NSString *nb;




@property (nonatomic, copy)NSString *pcbaStatus;


/// 0:Normal  1:Fault
@property (nonatomic, assign)NSInteger motorState;

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock;;

@end

NS_ASSUME_NONNULL_END
