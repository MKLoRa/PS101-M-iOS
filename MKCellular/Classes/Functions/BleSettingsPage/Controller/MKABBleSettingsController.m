//
//  MKABBleSettingsController.m
//  MKCellular_Example
//
//  Created by aa on 2022/6/11.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKABBleSettingsController.h"

#import "MKABBleSettingsModel.h"

@interface MKLoRaBleSettingsController (MKSuperCall)
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section;
@end

@implementation MKABBleSettingsController

- (instancetype)init {
    if (self = [super init]) {
        MKABBleSettingsModel *model = [[MKABBleSettingsModel alloc] init];
        model.settingsController = self;
        self.protocol = model;
    }
    return self;
}

#pragma mark - UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 2) {
        //本模块不支持 Beacon Mode
        return 0;
    }
    return [super tableView:tableView numberOfRowsInSection:section];
}

@end
