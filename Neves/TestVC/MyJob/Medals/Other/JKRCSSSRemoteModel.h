//
//  JKRCSSSRemoteModel.h
//  Neves_Example
//
//  Created by aa on 2025/11/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JKRCSSSRemoteModel : NSObject

/// 远程下载链接
@property (nonatomic, copy, nullable) NSString *url;
/// 总帧数（必填）
@property (nonatomic, assign) NSInteger frameCount;
/// 单帧的“点”尺寸（必填，等于美术导出的帧宽高）
@property (nonatomic, assign) CGSize frameSize;
/// 每轮时长（秒），默认 0.8
@property (nonatomic, assign) CFTimeInterval duration;
/// 每行多少帧（可选；=0 表示自动按整行计算，适合横向整排；>0 表示网格）
@property (nonatomic, assign) NSInteger framesPerRow;

/// 资源唯一ID（本地生成）
@property (readonly, nullable) NSString *identity;

@end

NS_ASSUME_NONNULL_END
