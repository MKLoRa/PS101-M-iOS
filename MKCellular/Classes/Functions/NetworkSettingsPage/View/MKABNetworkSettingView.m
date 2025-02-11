//
//  MKABNetworkSettingView.m
//  MKCellular_Example
//
//  Created by aa on 2023/11/1.
//  Copyright © 2023 lovexiaoxia. All rights reserved.
//

#import "MKABNetworkSettingView.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "NSString+MKAdd.h"

#import "MKTextField.h"
#import "MKCustomUIAdopter.h"
#import "MKPickerView.h"

#import "MKABConnectModel.h"

@implementation MKABNetworkSettingViewModel
@end

@interface MKABNetworkSettingView ()

@property (nonatomic, strong)UIView *topLineView;

@property (nonatomic, strong)UILabel *networkSettingLabel;

@property (nonatomic, strong)UILabel *apnLabel;

@property (nonatomic, strong)MKTextField *apnTextField;

@property (nonatomic, strong)UILabel *userNameLabel;

@property (nonatomic, strong)MKTextField *userNameTextField;

@property (nonatomic, strong)UILabel *psdLabel;

@property (nonatomic, strong)MKTextField *psdTextField;

@property (nonatomic, strong)UILabel *priorityLabel;

@property (nonatomic, strong)UIButton *priorityButton;

@property (nonatomic, strong)NSArray *priorityList;

@end

@implementation MKABNetworkSettingView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self addSubview:self.topLineView];
        [self.topLineView addSubview:self.networkSettingLabel];
        
        [self addSubview:self.apnLabel];
        [self addSubview:self.apnTextField];
        
        if ([MKABConnectModel shared].is108Later) {
            [self addSubview:self.userNameLabel];
            [self addSubview:self.userNameTextField];
            
            [self addSubview:self.psdLabel];
            [self addSubview:self.psdTextField];
        }
        
        
        [self addSubview:self.priorityLabel];
        [self addSubview:self.priorityButton];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.topLineView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.right.mas_equalTo(0);
        make.top.mas_equalTo(0);
        make.height.mas_equalTo(20.f);
    }];
    [self.networkSettingLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.centerY.mas_equalTo(self.topLineView.mas_centerY);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    [self.apnTextField mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15.f);
        make.left.mas_equalTo(self.apnLabel.mas_right).mas_offset(15.f);
        make.top.mas_equalTo(self.topLineView.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(30.f);
    }];
    [self.apnLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.width.mas_equalTo(120.f);
        make.centerY.mas_equalTo(self.apnTextField.mas_centerY);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    if ([MKABConnectModel shared].is108Later) {
        [self.userNameTextField mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-15.f);
            make.left.mas_equalTo(self.userNameLabel.mas_right).mas_offset(15.f);
            make.top.mas_equalTo(self.apnTextField.mas_bottom).mas_offset(10.f);
            make.height.mas_equalTo(30.f);
        }];
        [self.userNameLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15.f);
            make.width.mas_equalTo(120.f);
            make.centerY.mas_equalTo(self.userNameTextField.mas_centerY);
            make.height.mas_equalTo(MKFont(15.f).lineHeight);
        }];
        [self.psdTextField mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-15.f);
            make.left.mas_equalTo(self.psdLabel.mas_right).mas_offset(15.f);
            make.top.mas_equalTo(self.userNameTextField.mas_bottom).mas_offset(10.f);
            make.height.mas_equalTo(30.f);
        }];
        [self.psdLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15.f);
            make.width.mas_equalTo(120.f);
            make.centerY.mas_equalTo(self.psdTextField.mas_centerY);
            make.height.mas_equalTo(MKFont(15.f).lineHeight);
        }];
        [self.priorityButton mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-15.f);
            make.left.mas_equalTo(self.priorityLabel.mas_right).mas_offset(15.f);
            make.top.mas_equalTo(self.psdTextField.mas_bottom).mas_offset(10.f);
            make.height.mas_equalTo(30.f);
        }];
        [self.priorityLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15.f);
            make.width.mas_equalTo(120.f);
            make.centerY.mas_equalTo(self.priorityButton.mas_centerY);
            make.height.mas_equalTo(MKFont(15.f).lineHeight);
        }];
        return;
    }
    [self.priorityButton mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15.f);
        make.left.mas_equalTo(self.priorityLabel.mas_right).mas_offset(15.f);
        make.top.mas_equalTo(self.apnTextField.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(30.f);
    }];
    [self.priorityLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.width.mas_equalTo(120.f);
        make.centerY.mas_equalTo(self.priorityButton.mas_centerY);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
}

#pragma mark - event method
- (void)priorityButtonPressed {
    NSInteger index = 0;
    for (NSInteger i = 0; i < self.priorityList.count; i ++) {
        if ([self.priorityButton.titleLabel.text isEqualToString:self.priorityList[i]]) {
            index = i;
            break;
        }
    }
    
    MKPickerView *pickView = [[MKPickerView alloc] init];
    [pickView showPickViewWithDataList:self.priorityList selectedRow:index block:^(NSInteger currentRow) {
        [self.priorityButton setTitle:self.priorityList[currentRow] forState:UIControlStateNormal];
        if ([self.delegate respondsToSelector:@selector(ab_networkSettingView_priorityChanged:)]) {
            [self.delegate ab_networkSettingView_priorityChanged:currentRow];
        }
    }];
}

#pragma mark - setter
- (void)setDataModel:(MKABNetworkSettingViewModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel || ![_dataModel isKindOfClass:MKABNetworkSettingViewModel.class]) {
        return;
    }
    self.apnTextField.text = SafeStr(_dataModel.apn);
    if ([MKABConnectModel shared].is108Later) {
        self.userNameTextField.text = SafeStr(_dataModel.userName);
        self.psdTextField.text = SafeStr(_dataModel.password);
    }
    [self.priorityButton setTitle:self.priorityList[_dataModel.priority] forState:UIControlStateNormal];
}

#pragma mark - getter
- (UIView *)topLineView {
    if (!_topLineView) {
        _topLineView = [[UIView alloc] init];
        _topLineView.backgroundColor = RGBCOLOR(242, 242, 242);
    }
    return _topLineView;
}

- (UILabel *)networkSettingLabel {
    if (!_networkSettingLabel) {
        _networkSettingLabel = [[UILabel alloc] init];
        _networkSettingLabel.textAlignment = NSTextAlignmentLeft;
        _networkSettingLabel.textColor = DEFAULT_TEXT_COLOR;
        _networkSettingLabel.font = MKFont(15.f);
        _networkSettingLabel.text = @"Network Setting";
    }
    return _networkSettingLabel;
}

- (UILabel *)apnLabel {
    if (!_apnLabel) {
        _apnLabel = [[UILabel alloc] init];
        _apnLabel.textAlignment = NSTextAlignmentLeft;
        _apnLabel.textColor = DEFAULT_TEXT_COLOR;
        _apnLabel.font = MKFont(15.f);
        _apnLabel.text = @"APN";
    }
    return _apnLabel;
}

- (MKTextField *)apnTextField {
    if (!_apnTextField) {
        _apnTextField = [MKCustomUIAdopter customNormalTextFieldWithText:@""
                                                             placeHolder:@"0-99 Characters"
                                                                textType:mk_normal];
        _apnTextField.maxLength = 99;
        if ([MKABConnectModel shared].is108Later) {
            _apnTextField.placeholder = @"0-59 Characters";
            _apnTextField.maxLength = 59;
        }
        @weakify(self);
        _apnTextField.textChangedBlock = ^(NSString * _Nonnull text) {
            @strongify(self);
            if ([self.delegate respondsToSelector:@selector(ab_networkSettingView_textFieldChanged:text:)]) {
                [self.delegate ab_networkSettingView_textFieldChanged:0 text:text];
            }
        };
    }
    return _apnTextField;
}

- (UILabel *)userNameLabel {
    if (!_userNameLabel) {
        _userNameLabel = [[UILabel alloc] init];
        _userNameLabel.textAlignment = NSTextAlignmentLeft;
        _userNameLabel.textColor = DEFAULT_TEXT_COLOR;
        _userNameLabel.font = MKFont(15.f);
        _userNameLabel.text = @"Username";
    }
    return _userNameLabel;
}

- (MKTextField *)userNameTextField {
    if (!_userNameTextField) {
        _userNameTextField = [MKCustomUIAdopter customNormalTextFieldWithText:@""
                                                                  placeHolder:@"0-99 Characters"
                                                                     textType:mk_normal];
        _userNameTextField.maxLength = 99;
        @weakify(self);
        _userNameTextField.textChangedBlock = ^(NSString * _Nonnull text) {
            @strongify(self);
            if ([self.delegate respondsToSelector:@selector(ab_networkSettingView_textFieldChanged:text:)]) {
                [self.delegate ab_networkSettingView_textFieldChanged:1 text:text];
            }
        };
    }
    return _userNameTextField;
}

- (UILabel *)psdLabel {
    if (!_psdLabel) {
        _psdLabel = [[UILabel alloc] init];
        _psdLabel.textAlignment = NSTextAlignmentLeft;
        _psdLabel.textColor = DEFAULT_TEXT_COLOR;
        _psdLabel.font = MKFont(15.f);
        _psdLabel.text = @"Password";
    }
    return _psdLabel;
}

- (MKTextField *)psdTextField {
    if (!_psdTextField) {
        _psdTextField = [MKCustomUIAdopter customNormalTextFieldWithText:@""
                                                             placeHolder:@"0-99 Characters"
                                                                textType:mk_normal];
        _psdTextField.maxLength = 99;
        @weakify(self);
        _psdTextField.textChangedBlock = ^(NSString * _Nonnull text) {
            @strongify(self);
            if ([self.delegate respondsToSelector:@selector(ab_networkSettingView_textFieldChanged:text:)]) {
                [self.delegate ab_networkSettingView_textFieldChanged:2 text:text];
            }
        };
    }
    return _psdTextField;
}

- (UILabel *)priorityLabel {
    if (!_priorityLabel) {
        _priorityLabel = [[UILabel alloc] init];
        _priorityLabel.textAlignment = NSTextAlignmentLeft;
        _priorityLabel.textColor = DEFAULT_TEXT_COLOR;
        _priorityLabel.font = MKFont(15.f);
        _priorityLabel.text = @"Network Priority";
    }
    return _priorityLabel;
}

- (UIButton *)priorityButton {
    if (!_priorityButton) {
        _priorityButton = [MKCustomUIAdopter customButtonWithTitle:@"NB-IOT"
                                                            target:self
                                                            action:@selector(priorityButtonPressed)];
    }
    return _priorityButton;
}

- (NSArray *)priorityList {
    if (!_priorityList) {
        _priorityList = @[@"NB-IOT",@"eMTC",@"NB-IOT>>eMTC",@"eMTC>>NB-IOT"];
    }
    return _priorityList;
}

@end
