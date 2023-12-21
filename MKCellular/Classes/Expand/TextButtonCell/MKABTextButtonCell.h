//
//  MKABTextButtonCell.h
//  MKCellular_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABTextButtonCellModel : NSObject

/// cell唯一识别号
@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *leftMsg;

@property (nonatomic, copy)NSString *rightMsg;

@property (nonatomic, copy)NSString *rightButtonTitle;

@end

@protocol MKABTextButtonCellDelegate <NSObject>

/// 用户点击了右侧按钮
/// @param index cell所在序列号
- (void)ab_textButtonCell_buttonAction:(NSInteger)index;

@end

@interface MKABTextButtonCell : MKBaseCell

@property (nonatomic, strong)MKABTextButtonCellModel *dataModel;

@property (nonatomic, weak)id <MKABTextButtonCellDelegate>delegate;

+ (MKABTextButtonCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
