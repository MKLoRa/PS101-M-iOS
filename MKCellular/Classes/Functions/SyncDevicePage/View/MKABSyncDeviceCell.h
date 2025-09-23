//
//  MKABSyncDeviceCell.h
//  MKCellular_Example
//
//  Created by aa on 2025/3/7.
//  Copyright © 2025 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABSyncDeviceCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, assign)BOOL selected;

@property (nonatomic, copy)NSString *macAddress;

@property (nonatomic, copy)NSString *deviceName;

@property (nonatomic, copy)NSString *lwtTopic;

@property (nonatomic, copy)NSString *subscribedTopic;

@property (nonatomic, copy)NSString *publishedTopic;

@end

@protocol MKABSyncDeviceCellDelegate <NSObject>

- (void)ab_syncDeviceCell_selected:(BOOL)selected index:(NSInteger)index;

@end

@interface MKABSyncDeviceCell : MKBaseCell

@property (nonatomic, strong)MKABSyncDeviceCellModel *dataModel;

@property (nonatomic, weak)id <MKABSyncDeviceCellDelegate>delegate;

+ (MKABSyncDeviceCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
