//
//  MKABImportServerController.h
//  MKCellular_Example
//
//  Created by aa on 2023/9/19.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseViewController.h>

NS_ASSUME_NONNULL_BEGIN

@protocol MKABImportServerControllerDelegate <NSObject>

- (void)ab_selectedServerParams:(NSString *)fileName;

@end

@interface MKABImportServerController : MKBaseViewController

@property (nonatomic, weak)id <MKABImportServerControllerDelegate>delegate;

@end

NS_ASSUME_NONNULL_END
