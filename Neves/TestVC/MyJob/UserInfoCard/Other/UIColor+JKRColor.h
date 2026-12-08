//
//  UIColor+JKRColor.h
//  Neves_Example
//
//  Created by Howie on 2021/8/26.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIColor (JKRColor)

/// 贵族文字颜色
+ (instancetype)colorWithNobility:(NSInteger)nobility svip:(NSInteger)svip defaultColor:(nonnull UIColor *)defaultColor ;

/// ID文字颜色
+ (instancetype)colorWithIDLv:(NSInteger)idLv defaultColor:(nullable UIColor *)defaultColor;

/// 家族铭牌文字颜色
+ (instancetype)jkr_familynamepltesTextColorWithFamilyLv:(NSInteger)familyLv;

/// 家族进度条颜色
+ (instancetype)jkr_familyLvProgressColorWithFamilyLv:(NSInteger)familyLv;

/// 家族顶栏颜色
+ (instancetype)jkr_familyTabBarColorWithFamilyLv:(NSInteger)familyLv;

/// 神秘人昵称颜色
+ (instancetype)jkr_mysteryNicknameColor;

/// 靓号id文字颜色
+ (NSArray<UIColor *> *)fancyIdTextColorWithIdLv:(NSInteger)idLv defaultColor:(nullable UIColor *)defaultColor;

/// 靓号id描边颜色
+ (nullable UIColor *)fancyIdStrokeColorWithIdLv:(NSInteger)idLv;

@end

NS_ASSUME_NONNULL_END
