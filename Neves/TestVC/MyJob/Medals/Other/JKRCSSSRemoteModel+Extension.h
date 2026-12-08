//
//  JKRCSSSRemoteModel+Extension.h
//  Neves_Example
//
//  Created by aa on 2025/12/3.
//
//  业务属性（使用分类不影响原模型的结构）
//

#import "JKRCSSSRemoteModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface JKRCSSSRemoteModel (Extension)

/// 对称方向的远程下载链接（主要用于解码后使用该属性进行存储，待编码时使用）
/// - PS: `url`是当前语言方向的下载链接，而该属性则是对称方向的下载链接
/// - 🌰： 阿语环境下，`url`对应的是`spriteAr`，该属性则是`sprite`
@property (nonatomic, copy, nullable) NSString *eml_mirrorUrl;

@end

NS_ASSUME_NONNULL_END
