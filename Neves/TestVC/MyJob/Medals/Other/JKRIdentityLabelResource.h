//
//  JKRIdentityLabelResource.h
//  Neves_Example
//
//  Created by 胡怀刈 on 2026/7/29.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JKRIdentityLabelResource : NSObject <NSCoding>

/// 图片资源宽
@property (nonatomic, assign) CGFloat weight;
/// 图片资源高
@property (nonatomic, assign) CGFloat height;
/// 图片资源
@property (nonatomic, copy, nullable) NSString *resourceUrl;

@end

NS_ASSUME_NONNULL_END
