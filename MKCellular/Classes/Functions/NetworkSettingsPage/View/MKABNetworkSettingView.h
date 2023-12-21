//
//  MKABNetworkSettingView.h
//  MKCellular_Example
//
//  Created by aa on 2023/11/1.
//  Copyright © 2023 lovexiaoxia. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABNetworkSettingViewModel : NSObject

@property (nonatomic, copy)NSString *apn;

///  0:NB-IOT        1:eMTC        2:NB-IOT>>eMTC       3:eMTC>>NB-IOT
@property (nonatomic, assign)NSInteger priority;

@end

@protocol MKABNetworkSettingViewDelegate <NSObject>

- (void)ab_networkSettingView_apnChanged:(NSString *)apn;

- (void)ab_networkSettingView_priorityChanged:(NSInteger)priority;

@end

@interface MKABNetworkSettingView : UIView

@property (nonatomic, strong)MKABNetworkSettingViewModel *dataModel;

@property (nonatomic, weak)id <MKABNetworkSettingViewDelegate>delegate;

@end

NS_ASSUME_NONNULL_END
