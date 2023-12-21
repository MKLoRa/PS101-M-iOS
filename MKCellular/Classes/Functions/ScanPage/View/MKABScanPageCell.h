//
//  MKABScanPageCell.h
//  MKCellular_Example
//
//  Created by aa on 2023/6/26.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@protocol MKABScanPageCellDelegate <NSObject>

/// 连接按钮点击事件
/// @param index 当前cell的row
- (void)ab_scanCellConnectButtonPressed:(NSInteger)index;

@end

@class MKABScanPageModel;
@interface MKABScanPageCell : MKBaseCell

@property (nonatomic, strong)MKABScanPageModel *dataModel;

@property (nonatomic, weak)id <MKABScanPageCellDelegate>delegate;

+ (MKABScanPageCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
