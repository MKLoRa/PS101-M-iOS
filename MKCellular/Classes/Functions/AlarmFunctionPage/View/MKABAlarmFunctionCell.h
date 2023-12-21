//
//  MKABAlarmFunctionCell.h
//  MKCellular_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABAlarmFunctionCellModel : NSObject

@property (nonatomic, copy)NSString *exitTime;

@end

@protocol MKABAlarmFunctionCellDelegate <NSObject>

- (void)ab_exitAlarmTypeChanged:(NSString *)value;

@end

@interface MKABAlarmFunctionCell : MKBaseCell

@property (nonatomic, strong)MKABAlarmFunctionCellModel *dataModel;

@property (nonatomic, weak)id <MKABAlarmFunctionCellDelegate>delegate;

+ (MKABAlarmFunctionCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
