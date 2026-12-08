//
//  UILabel+JKRExtension.h
//  Neves_Example
//
//  Created by Howie on 2021/12/13.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UILabel (JKRExtension)

/// 配置靓号文字
- (void)jkr_setSuidWithSuid:(nullable NSString *)suid suidLv:(NSInteger)suidLv fontSize:(CGFloat)fontSize defaultTextColor:(nullable UIColor *)defaultTextColor;

/// 配置靓号闪动文字（如果控件支持）
- (void)jkr_setSuidWithSuid:(nullable NSString *)suid suidLv:(NSInteger)suidLv nobility:(NSInteger)nobility svip:(NSInteger)svip fontSize:(CGFloat)fontSize defaultTextColor:(nullable UIColor *)defaultTextColor;

- (void)jkr_setSuidWithSuid:(nullable NSString *)suid suidLv:(NSInteger)suidLv nobility:(NSInteger)nobility svip:(NSInteger)svip fitScreenWidthFontSize:(CGFloat)fontSize defaultTextColor:(nullable UIColor *)defaultTextColor;

- (void)jkr_setSuidWithSuid:(nullable NSString *)suid suidLv:(NSInteger)suidLv fitScreenWidthFontSize:(CGFloat)fontSize defaultTextColor:(nullable UIColor *)defaultTextColor;

//- (void)jkr_setSuidWithSuid:(nullable NSString *)suid suidLv:(NSInteger)suidLv nobility:(NSInteger)nobility fitScreenWidthFontSize:(CGFloat)fontSize defaultTextColor:(nullable UIColor *)defaultTextColor;

/// 配置用户昵称
- (void)jkr_setNickNameWithNickName:(nullable NSString *)nickName nobility:(NSInteger)nobility svip:(NSInteger)svip defaultTextColor:(nullable UIColor *)defaultTextColor;
/// 配置用户昵称
- (void)jkr_setNickNameWithNickName:(nullable NSString *)nickName nobility:(NSInteger)nobility svip:(NSInteger)svip showMask:(BOOL)showMask defaultTextColor:(nullable UIColor *)defaultTextColor;

/// 配置神秘人用户昵称
- (void)jkr_setMysteryNickname:(nullable NSString *)nickName defaultTextColor:(nullable UIColor *)defaultTextColor;
/// 配置神秘人用户昵称
- (void)jkr_setMysteryNickname:(nullable NSString *)nickName showMask:(BOOL)showMask defaultTextColor:(nullable UIColor *)defaultTextColor;

/// 配置家族名文字
- (void)jkr_setFamilyLvNameWithFamilyLv:(NSInteger)familyLv;

/// 配置家族铭牌文字
- (void)jkr_setFamilyNameplatesWithFamilyNameplates:(nullable NSString *)nameplates familyLv:(NSInteger)familyLv fontSize:(CGFloat)fontSize;

@end

NS_ASSUME_NONNULL_END
