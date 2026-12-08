//
//  JKRInfluenceLvView.h
//  Neves_Example
//
//  Created by 胡怀刈 on 2024/8/30.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface JKRInfluenceLvView : UIView

+ (CGFloat)getWidthWithHeight:(CGFloat)height;
+ (CGFloat)getHeightWithWidth:(CGFloat)width;

- (void)jkr_setIconWithInfluenceLevel:(NSInteger)level; // autoHide -> YES
- (void)jkr_setIconWithInfluenceLevel:(NSInteger)level autoHide:(BOOL)autoHide;

@end

NS_ASSUME_NONNULL_END
