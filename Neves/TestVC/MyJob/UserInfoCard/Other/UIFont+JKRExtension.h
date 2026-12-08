//
//  UIFont+JKRExtension.h
//  Neves_Example
//
//  Created by Howie on 2021/12/13.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIFont (JKRExtension)

/// 家族铭牌字体
+ (instancetype)jkr_familynametesFontWithFontSize:(CGFloat)fontSize;

/// ID字体
+ (instancetype)jkr_idFontWithIDLv:(NSInteger)idLv fontSize:(CGFloat)fontSize;

+ (instancetype)jkr_idFontWithIDLv:(NSInteger)idLv fitScreenWidthFontSize:(CGFloat)fontSize;

+ (instancetype)jkr_fitSystemFontOfSize:(CGFloat)fontSize weight:(UIFontWeight)weight;
+ (instancetype)jkr_fitSystemFontOfSize:(CGFloat)fontSize;
+ (instancetype)jkr_fitFontWithName:(NSString *)fontName size:(CGFloat)fontSize;

@end

NS_ASSUME_NONNULL_END

