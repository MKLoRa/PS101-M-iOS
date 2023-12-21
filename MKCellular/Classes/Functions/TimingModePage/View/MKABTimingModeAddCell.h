//
//  MKABTimingModeAddCell.h
//  MKCellular_Example
//
//  Created by aa on 2023/7/1.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABTimingModeAddCellModel : NSObject

@property (nonatomic, copy)NSString *msg;

@end

@protocol MKABTimingModeAddCellDelegate <NSObject>

- (void)ab_addButtonPressed;

@end

@interface MKABTimingModeAddCell : MKBaseCell

@property (nonatomic, strong)MKABTimingModeAddCellModel *dataModel;

@property (nonatomic, weak)id <MKABTimingModeAddCellDelegate>delegate;

+ (MKABTimingModeAddCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
