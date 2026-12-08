//
//  JKRNewCPContentUser.h
//  Neves_Example
//
//  Created by Howie on 2021/6/9.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface JKRNewCPContentUser : NSObject <NSCoding>
@property (nonatomic, assign) NSInteger uid;
@property (nonatomic, assign) NSInteger duid;
@property (nonatomic, strong) NSString *nickname;
@property (nonatomic, strong) NSString *avatarurl;
@property (nonatomic, copy) NSString *suid;
@property (nonatomic, assign) NSInteger suidLv;
@end

NS_ASSUME_NONNULL_END
