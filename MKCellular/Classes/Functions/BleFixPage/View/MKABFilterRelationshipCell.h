//
//  MKABFilterRelationshipCell.h
//  MKCellular_Example
//
//  Created by aa on 2023/6/29.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABFilterRelationshipCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *msg;

@property (nonatomic, assign)NSInteger dataListIndex;

@property (nonatomic, strong)NSArray *dataList;

@end

@protocol MKABFilterRelationshipCellDelegate <NSObject>

- (void)ab_filterRelationshipChanged:(NSInteger)index dataListIndex:(NSInteger)dataListIndex;

@end

@interface MKABFilterRelationshipCell : MKBaseCell

@property (nonatomic, strong)MKABFilterRelationshipCellModel *dataModel;

@property (nonatomic, weak)id <MKABFilterRelationshipCellDelegate>delegate;

+ (MKABFilterRelationshipCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
