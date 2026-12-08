//
//  UILabel+JKRExtension.m
//  Neves_Example
//
//  Created by Howie on 2021/12/13.
//

#import "UILabel+JKRExtension.h"
#import "UIFont+JKRExtension.h"
#import "UIColor+JKRColor.h"
#import "JKRShimmeringLabel.h"
#import "JKRShimmeringMask.h"

@implementation UILabel (JKRExtension)

- (void)jkr_setSuidWithSuid:(nullable NSString *)suid suidLv:(NSInteger)suidLv fontSize:(CGFloat)fontSize defaultTextColor:(nullable UIColor *)defaultTextColor {
    if (!suid) {
        suid = @"";
    }
    self.font = [UIFont jkr_idFontWithIDLv:suidLv fontSize:fontSize];
    self.textColor = [UIColor colorWithIDLv:suidLv defaultColor:defaultTextColor];
    if (suidLv > 0) {
        self.text = [NSString stringWithFormat:@"%@", suid];
    } else {
        self.text = [NSString stringWithFormat:@"ID:%@", suid];
    }
}

- (void)jkr_setSuidWithSuid:(NSString *)suid suidLv:(NSInteger)suidLv nobility:(NSInteger)nobility svip:(NSInteger)svip fontSize:(CGFloat)fontSize defaultTextColor:(UIColor *)defaultTextColor {
    if (!suid) {
        suid = @"";
    }
    self.font = [UIFont jkr_idFontWithIDLv:suidLv fontSize:fontSize];
    self.textColor = [UIColor colorWithIDLv:suidLv defaultColor:defaultTextColor];
    if (suidLv > 0) {
        self.text = [NSString stringWithFormat:@"%@", suid];
    } else {
        self.text = [NSString stringWithFormat:@"ID:%@", suid];
    }
    if ([self isKindOfClass:[JKRShimmeringLabel class]]) {
        if ((nobility >= 6 || svip >= 8) && suidLv > 0) {
            ((JKRShimmeringLabel *)self).shimmerMask = [JKRShimmeringMask suidMaskWithSuidLv:suidLv];
        } else {
            ((JKRShimmeringLabel *)self).shimmerMask = nil;
        }
    }
}

- (void)jkr_setSuidWithSuid:(NSString *)suid suidLv:(NSInteger)suidLv fitScreenWidthFontSize:(CGFloat)fontSize defaultTextColor:(UIColor *)defaultTextColor {
    if (!suid) {
        suid = @"";
    }
    self.font = [UIFont jkr_idFontWithIDLv:suidLv fitScreenWidthFontSize:fontSize];
    self.textColor = [UIColor colorWithIDLv:suidLv defaultColor:defaultTextColor];
    if (suidLv > 0) {
        self.text = [NSString stringWithFormat:@"%@", suid];
    } else {
        self.text = [NSString stringWithFormat:@"ID:%@", suid];
    }
}

- (void)jkr_setSuidWithSuid:(NSString *)suid suidLv:(NSInteger)suidLv nobility:(NSInteger)nobility svip:(NSInteger)svip fitScreenWidthFontSize:(CGFloat)fontSize defaultTextColor:(UIColor *)defaultTextColor {
    if (!suid) {
        suid = @"";
    }
    self.font = [UIFont jkr_idFontWithIDLv:suidLv fitScreenWidthFontSize:fontSize];
    self.textColor = [UIColor colorWithIDLv:suidLv defaultColor:defaultTextColor];
    if (suidLv > 0) {
        self.text = [NSString stringWithFormat:@"%@", suid];
    } else {
        self.text = [NSString stringWithFormat:@"ID:%@", suid];
    }
    if ([self isKindOfClass:[JKRShimmeringLabel class]]) {
        if ((nobility >= 6 || svip >= 8) && suidLv > 0) {
            ((JKRShimmeringLabel *)self).shimmerMask = [JKRShimmeringMask suidMaskWithSuidLv:suidLv];
        } else {
            ((JKRShimmeringLabel *)self).shimmerMask = nil;
        }
    }
}

- (void)jkr_setNickNameWithNickName:(NSString *)nickName nobility:(NSInteger)nobility svip:(NSInteger)svip defaultTextColor:(UIColor *)defaultTextColor {
    if (!nickName) {
        nickName = @"";
    }
    if (!defaultTextColor) {
        defaultTextColor = [UIColor whiteColor];
    }
    self.textColor = [UIColor colorWithNobility:nobility svip:svip defaultColor:defaultTextColor];
    self.text = nickName;
}

- (void)jkr_setNickNameWithNickName:(NSString *)nickName nobility:(NSInteger)nobility svip:(NSInteger)svip showMask:(BOOL)showMask defaultTextColor:(UIColor *)defaultTextColor {
    if (!nickName) {
        nickName = @"";
    }
    if (!defaultTextColor) {
        defaultTextColor = [UIColor whiteColor];
    }
    self.textColor = [UIColor colorWithNobility:nobility svip:svip defaultColor:defaultTextColor];
    self.text = nickName;
    if ([self isKindOfClass:[JKRShimmeringLabel class]]) {
        if ((nobility >= 6 || svip >= 8) && showMask) {
            ((JKRShimmeringLabel *)self).shimmerMask = [JKRShimmeringMask nickNameMaskWithVip:nobility svip:svip];
        } else {
            ((JKRShimmeringLabel *)self).shimmerMask = nil;
        }
    }
}

- (void)jkr_setMysteryNickname:(NSString *)nickName defaultTextColor:(UIColor *)defaultTextColor {
    if (!nickName) {
        nickName = @"";
    }
    UIColor *textColor = [UIColor jkr_mysteryNicknameColor];
    if (!textColor) {
        textColor = defaultTextColor ? defaultTextColor : [UIColor whiteColor];
    }
    self.textColor = textColor;
    self.text = nickName;
}

- (void)jkr_setMysteryNickname:(NSString *)nickName showMask:(BOOL)showMask defaultTextColor:(UIColor *)defaultTextColor {
    if (!nickName) {
        nickName = @"";
    }
    UIColor *textColor = [UIColor jkr_mysteryNicknameColor];
    if (!textColor) {
        textColor = defaultTextColor ? defaultTextColor : [UIColor whiteColor];
    }
    self.textColor = textColor;
    self.text = nickName;
    if ([self isKindOfClass:[JKRShimmeringLabel class]]) {
        if (showMask) {
            ((JKRShimmeringLabel *)self).shimmerMask = [JKRShimmeringMask mysteryNicknameMask];
        } else {
            ((JKRShimmeringLabel *)self).shimmerMask = nil;
        }
    }
}

- (void)jkr_setFamilyLvNameWithFamilyLv:(NSInteger)familyLv {
    if (familyLv == 0) {
        self.text = @"黑铁家族";
    } else if (familyLv == 1) {
        self.text = @"青铜家族";
    } else if (familyLv == 2) {
        self.text = @"白银家族";
    } else if (familyLv >= 3) {
        self.text = @"黄金家族";
    }
}

- (void)jkr_setFamilyNameplatesWithFamilyNameplates:(nullable NSString *)nameplates familyLv:(NSInteger)familyLv fontSize:(CGFloat)fontSize {
    if (!nameplates) {
        nameplates = @"";
    }
    self.textColor = [UIColor jkr_familynamepltesTextColorWithFamilyLv:familyLv];
    self.font = [UIFont jkr_familynametesFontWithFontSize:fontSize];
    self.text = nameplates;
}

@end
