//
//  UIColor+JKRColor.m
//  Neves_Example
//
//  Created by Howie on 2021/8/26.
//

#import "UIColor+JKRColor.h"
#import "JPConstant.h"
#import "UIColor+JPExtension.h"

@implementation UIColor (JKRColor)

+ (UIImage *)jkr_getGradientImageFromColors:(NSArray*)colors imgSize:(CGSize)imgSize {
    NSMutableArray *ar = [NSMutableArray array];
    for (UIColor *c in colors) {
        [ar addObject:(id)c.CGColor];
    }
    UIGraphicsBeginImageContextWithOptions(imgSize, YES, 1);
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextSaveGState(context);
    CGColorSpaceRef colorSpace = CGColorGetColorSpace([[colors lastObject] CGColor]);
    CGGradientRef gradient = CGGradientCreateWithColors(colorSpace, (CFArrayRef)ar, NULL);
    CGPoint start = CGPointMake(0.0, 0.0);
    CGPoint end = CGPointMake(imgSize.width, 0.0);
    CGContextDrawLinearGradient(context, gradient, start, end, kCGGradientDrawsBeforeStartLocation | kCGGradientDrawsAfterEndLocation);
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    CGGradientRelease(gradient);
    CGContextRestoreGState(context);
    CGColorSpaceRelease(colorSpace);
    UIGraphicsEndImageContext();
    return image;
}

+ (UIColor *)nobleOrSvipColor {
    static UIColor *nobleOrSvipColor_;
    if (!nobleOrSvipColor_) {
        UIColor *c1 = [UIColor colorWithRed:101/255.0 green:241/255.0 blue:255/255.0 alpha:1];  // 青
        UIColor *c2 = [UIColor colorWithRed:246/255.0 green:202/255.0 blue:59/255.0 alpha:1];   // 黄
        UIColor *c3 = [UIColor colorWithRed:255/255.0 green:48/255.0 blue:173/255.0 alpha:1];   // 红
        UIImage *image = [UIColor jkr_getGradientImageFromColors:@[c1, c2, c3, c1, c3] imgSize:CGSizeMake(100, 40)];
        nobleOrSvipColor_ = [UIColor colorWithPatternImage:image];
    }
    return nobleOrSvipColor_;
}

+ (instancetype)colorWithNobility:(NSInteger)nobility svip:(NSInteger)svip defaultColor:(nonnull UIColor *)defaultColor {
    if (svip >= 8 || nobility >= 6){
        return self.nobleOrSvipColor ?: defaultColor;
    } else {
        switch (nobility) {
            case 5:
                return [UIColor jp_colorWithHexString:@"FF4343"];
            case 4:
                return [UIColor jp_colorWithHexString:@"A467FF"];
            case 3:
                return [UIColor jp_colorWithHexString:@"5496FF"];
            case 2:
                return [UIColor jp_colorWithHexString:@"4CE462"];
            case 1:
                return [UIColor jp_colorWithHexString:@"FF8E1F"];
            default:
                return defaultColor;
        }
    }
}

+ (instancetype)colorWithIDLv:(NSInteger)idLv defaultColor:(nullable UIColor *)defaultColor {
    if (idLv > 5 && idLv < 100) {
        idLv = 5;
    } else if (idLv > 100 && idLv < 1000) {
        idLv = 100;
    } else if (idLv > 1000) {
        idLv = 1000;
    }
    switch (idLv) {
        case 5:
            return [UIColor jp_colorWithHexString:@"FF577A"];
        case 4:
            return [UIColor jp_colorWithHexString:@"9F70FF"];
        case 3:
            return [UIColor jp_colorWithHexString:@"0081FF"];
        case 2:
            return [UIColor jp_colorWithHexString:@"009A54"];
        case 1:
            return [UIColor jp_colorWithHexString:@"FF7C26"];
        case 100:
            return [UIColor jp_colorWithHexString:@"EE2EFF"];
        case 1000:
            return [UIColor jp_colorWithHexString:@"FB1313"];
        default:
            return defaultColor ? defaultColor : [UIColor jp_colorWithHexString:@"666666"];
    }
}

+ (instancetype)jkr_familynamepltesTextColorWithFamilyLv:(NSInteger)familyLv {
    if (familyLv == 0) {
        return [UIColor jp_colorWithHexString:@"167000"];
    } else if (familyLv == 1) {
        return [UIColor jp_colorWithHexString:@"0064CC"];
    } else if (familyLv == 2) {
        return [UIColor jp_colorWithHexString:@"A04EFF"];
    } else if (familyLv >= 3) {
        return [UIColor jp_colorWithHexString:@"CB5603"];
    } else {
        return [UIColor jp_colorWithHexString:@"167000"];
    }
}

+ (instancetype)jkr_familyLvProgressColorWithFamilyLv:(NSInteger)familyLv {
    if (familyLv == 0) {
        return [UIColor jp_colorWithHexString:@"88FF88"];
    } else if (familyLv == 1) {
        return [UIColor jp_colorWithHexString:@"00D1FA"];
    } else if (familyLv == 2) {
        return [UIColor jp_colorWithHexString:@"D6B1FF"];
    } else if (familyLv >= 3) {
        return [UIColor jp_colorWithHexString:@"FFE290"];
    } else {
        return [UIColor jp_colorWithHexString:@"88FF88"];
    }
}

+ (instancetype)jkr_familyTabBarColorWithFamilyLv:(NSInteger)familyLv {
    if (familyLv == 0) {
        return [UIColor jp_colorWithHexString:@"3FD083"];
    } else if (familyLv == 1) {
        return [UIColor jp_colorWithHexString:@"2D81E7"];
    } else if (familyLv == 2) {
        return [UIColor jp_colorWithHexString:@"8663FF"];
    } else if (familyLv >= 3) {
        return [UIColor jp_colorWithHexString:@"FFB02F"];
    } else {
        return [UIColor jp_colorWithHexString:@"3FD083"];
    }
}

+ (instancetype)jkr_mysteryNicknameColor {
    return [UIColor jp_colorWithHexString:@"8200EC"];
}

+ (NSArray<UIColor *> *)fancyIdTextColorWithIdLv:(NSInteger)idLv defaultColor:(UIColor *)defaultColor {
    if (idLv <= 0) {
        return @[(defaultColor ? defaultColor : JPRGBColor(102, 102, 102))];
    }
    
    switch (idLv) {
        case 1:
            return @[JPRGBColor(255, 143, 45)];
        case 2:
            return @[JPRGBColor(121, 214, 210)];
        case 3:
            return @[JPRGBColor(113, 219, 123)];
        case 4:
            return @[JPRGBColor(88, 205, 255)];
        case 5:
            return @[JPRGBColor(173, 112, 255)];
        case 6:
            return @[JPRGBColor(111, 152, 255)];
        case 7:
            return @[JPRGBColor(255, 49, 52)];
        default: // 8+
            return @[JPRGBColor(255, 192, 6), JPRGBColor(255, 248, 83), JPRGBColor(255, 192, 6)];
    }
}

+ (UIColor *)fancyIdStrokeColorWithIdLv:(NSInteger)idLv {
    if (idLv <= 0) {
        return nil;
    }
    
    switch (idLv) {
        case 1:
            return JPRGBColor(58, 19, 0);
        case 2:
            return JPRGBColor(0, 53, 53);
        case 3:
            return JPRGBColor(3, 56, 0);
        case 4:
            return JPRGBColor(0, 22, 68);
        case 5:
            return JPRGBColor(17, 0, 57);
        case 6:
            return JPRGBColor(5, 0, 66);
        case 7:
            return JPRGBColor(66, 0, 0);
        default: // 8+
            return JPRGBColor(66, 26, 0);
    }
}

@end
