//
//  MKABMQTTLWTForDeviceView.h
//  MKCellular_Example
//
//  Created by aa on 2023/9/19.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABMQTTLWTForDeviceViewModel : NSObject

@property (nonatomic, assign)BOOL lwtStatus;

@property (nonatomic, assign)BOOL lwtRetain;

@property (nonatomic, assign)NSInteger lwtQos;

@property (nonatomic, copy)NSString *lwtTopic;

@property (nonatomic, copy)NSString *lwtPayload;

@end

@protocol MKABMQTTLWTForDeviceViewDelegate <NSObject>

- (void)ab_lwt_statusChanged:(BOOL)isOn;

- (void)ab_lwt_retainChanged:(BOOL)isOn;

- (void)ab_lwt_qosChanged:(NSInteger)qos;

- (void)ab_lwt_topicChanged:(NSString *)text;

- (void)ab_lwt_payloadChanged:(NSString *)text;

@end

@interface MKABMQTTLWTForDeviceView : UIView

@property (nonatomic, strong)MKABMQTTLWTForDeviceViewModel *dataModel;

@property (nonatomic, weak)id <MKABMQTTLWTForDeviceViewDelegate>delegate;

@end

NS_ASSUME_NONNULL_END
