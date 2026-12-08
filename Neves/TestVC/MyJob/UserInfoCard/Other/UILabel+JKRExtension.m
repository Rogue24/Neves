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
//#import "NSString+JKRLocalized.h"

@implementation UILabel (JKRExtension)

static inline CGFloat JKRSafePointSize(CGFloat s, CGFloat fallback) {
    if (!isfinite(s) || s <= 0) return (fallback > 0 ? fallback : 12);
    if (s < 6)  return 6;
    if (s > 96) return 96;
    return s;
}

//static inline UIFont *JKRSafeFont(UIFont *font, CGFloat fallbackSize) {
//    if (!font) return [UIFont systemFontOfSize:JKRSafePointSize(fallbackSize, 14)];
//    CGFloat ps = JKRSafePointSize(font.pointSize, fallbackSize);
//    if (!isfinite(font.pointSize) || font.pointSize <= 0 || fabs(font.pointSize - ps) > 0.01) {
//        return [UIFont fontWithDescriptor:font.fontDescriptor size:ps];
//    }
//    return font;
//}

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
//    if (familyLv == 0) {
//        self.text = JKRLocalizedString(@"str_family_level_name1", @"");
//    } else if (familyLv == 1) {
//        self.text = JKRLocalizedString(@"str_family_level_name2", @"");
//    } else if (familyLv == 2) {
//        self.text = JKRLocalizedString(@"str_family_level_name3", @"");
//    } else if (familyLv >= 3) {
//        self.text = JKRLocalizedString(@"str_family_level_name4", @"");
//    }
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
