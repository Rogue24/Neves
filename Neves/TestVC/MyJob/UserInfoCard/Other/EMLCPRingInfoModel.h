//
//  EMLCPRingInfoModel.h
//  Neves_Example
//
//  Created by Emily Huang on 2023/10/27.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMLCPRingInfoModel : NSObject
/// 戒指ID
@property (nonatomic, assign) NSInteger ringId;
/// 戒指静态图
@property (nonatomic, copy) NSString *image;
/// 戒指动效
@property (nonatomic, copy) NSString *effect;
/// 戒指等级
@property (nonatomic, copy) NSString *ringLv;
/// 佩戴动效开场mp4（S级才有）
@property (nonatomic, copy) NSString *beginMp4;
/// 循环mp4（S级才有）
@property (nonatomic, copy) NSString *loopMp4;
@end

NS_ASSUME_NONNULL_END
