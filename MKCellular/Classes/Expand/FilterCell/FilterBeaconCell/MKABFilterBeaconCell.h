//
//  MKABFilterBeaconCell.h
//  MKCellular_Example
//
//  Created by aa on 2023/7/3.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABFilterBeaconCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, copy)NSString *minValue;

@property (nonatomic, copy)NSString *maxValue;

@end

@protocol MKABFilterBeaconCellDelegate <NSObject>

- (void)mk_ab_beaconMinValueChanged:(NSString *)value index:(NSInteger)index;

- (void)mk_ab_beaconMaxValueChanged:(NSString *)value index:(NSInteger)index;

@end

@interface MKABFilterBeaconCell : MKBaseCell

@property (nonatomic, strong)MKABFilterBeaconCellModel *dataModel;

@property (nonatomic, weak)id <MKABFilterBeaconCellDelegate>delegate;

+ (MKABFilterBeaconCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
