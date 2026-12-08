//
//  UIFont+JKRExtension.m
//  Neves_Example
//
//  Created by Howie on 2021/12/13.
//

#import "UIFont+JKRExtension.h"

@implementation UIFont (JKRExtension)

static inline CGFloat JKRSafePointSize(CGFloat s, CGFloat fallback) {
    // 合法 & 有效；并做合理 clamp，避免极端值触发 CoreText 断言
    if (!isfinite(s) || s <= 0) return (fallback > 0 ? fallback : 12);
    if (s < 6)  return 6;
    if (s > 96) return 96;
    return s;
}

static inline CGFloat JKRScaledBase(CGFloat base) {
    // 屏宽比可能为 0/NaN（离屏/未布局），此时回退为 1.0（不缩放）
    CGSize sz = UIScreen.mainScreen.bounds.size;
    CGFloat ratio = sz.width / 375.0;
    if (!isfinite(ratio) || ratio <= 0) ratio = 1.0;
    return JKRSafePointSize(base * ratio, base);
}

static inline UIFont *JKRFontOrSystem(NSString *name, CGFloat size, UIFontWeight weight) {
    size = JKRSafePointSize(size, 14);
    if (name.length > 0) {
        UIFont *f = [UIFont fontWithName:name size:size];
        if (f) return f;
        // 简单的 italic 回退（常见 “*Italic” 名称找不到时）
        if ([name.lowercaseString containsString:@"italic"]) {
            UIFontDescriptor *desc = [UIFont systemFontOfSize:size weight:weight].fontDescriptor;
            desc = [desc fontDescriptorWithSymbolicTraits:desc.symbolicTraits | UIFontDescriptorTraitItalic];
            UIFont *fi = [UIFont fontWithDescriptor:desc size:size];
            if (fi) return fi;
        }
    }
    return [UIFont systemFontOfSize:size weight:weight];
}

+ (instancetype)jkr_fitSystemFontOfSize:(CGFloat)fontSize weight:(UIFontWeight)weight {
//    if (fontSize <= 0) {
//        fontSize = 18;
//    }
    CGFloat size = JKRScaledBase(fontSize);
    return [UIFont systemFontOfSize:size weight:weight];
}

+ (instancetype)jkr_fitSystemFontOfSize:(CGFloat)fontSize {
    return [self jkr_fitSystemFontOfSize:fontSize weight:UIFontWeightRegular];
}

+ (instancetype)jkr_fitFontWithName:(NSString *)fontName size:(CGFloat)fontSize {
    CGFloat sz = JKRScaledBase(fontSize);
    return JKRFontOrSystem(fontName, sz, UIFontWeightRegular);
//    return [UIFont fontWithName:fontName size:fontSize * YYScreenSize().width / 375.0];
}

+ (instancetype)jkr_familynametesFontWithFontSize:(CGFloat)fontSize {
    CGFloat size = JKRSafePointSize(fontSize, 14);
    return [UIFont systemFontOfSize:size weight:UIFontWeightSemibold];
}

+ (instancetype)jkr_idFontWithIDLv:(NSInteger)idLv fontSize:(CGFloat)fontSize {
//    if (idLv > 0) {
//        return [UIFont fontWithName:@"HelveticaNeue-MediumItalic" size:fontSize];
//    } else {
//        return [UIFont fontWithName:@"HelveticaNeue" size:fontSize];
//    }
    CGFloat size = JKRSafePointSize(fontSize, 14);
    if (idLv > 0) {
        return JKRFontOrSystem(@"HelveticaNeue-MediumItalic", size, UIFontWeightMedium);
    } else {
        return JKRFontOrSystem(@"HelveticaNeue", size, UIFontWeightRegular);
    }
}

+ (instancetype)jkr_idFontWithIDLv:(NSInteger)idLv fitScreenWidthFontSize:(CGFloat)fontSize {
    CGFloat sz = JKRScaledBase(fontSize);
    if (idLv > 0) {
        return JKRFontOrSystem(@"HelveticaNeue-MediumItalic", sz, UIFontWeightMedium);
    } else {
        return JKRFontOrSystem(@"HelveticaNeue", sz, UIFontWeightRegular);
    }
//    if (idLv > 0) {
//        return [UIFont fontWithName:@"HelveticaNeue-MediumItalic" size:fontSize * YYScreenSize().width / 375.0];
//    } else {
//        return [UIFont fontWithName:@"HelveticaNeue" size:fontSize * YYScreenSize().width / 375.0];
//    }
}

@end
