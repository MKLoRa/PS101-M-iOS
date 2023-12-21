//
//  MKABDebuggerCell.h
//  MKCellular_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKABDebuggerCellModel : NSObject

@property (nonatomic, assign)NSInteger index;

@property (nonatomic, copy)NSString *timeMsg;

@property (nonatomic, assign)BOOL selected;

@property (nonatomic, copy)NSString *logInfo;

@end

@protocol MKABDebuggerCellDelegate <NSObject>

- (void)ab_debuggerCellSelectedChanged:(NSInteger)index selected:(BOOL)selected;

@end

@interface MKABDebuggerCell : MKBaseCell

@property (nonatomic, strong)MKABDebuggerCellModel *dataModel;

@property (nonatomic, weak)id <MKABDebuggerCellDelegate>delegate;

+ (MKABDebuggerCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
