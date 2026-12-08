//
//  EMLLogger.h
//  Neves_Example
//
//  Created by Emily Huang on 2023/11/27.
//

#import <Foundation/Foundation.h>

#ifdef DEBUG
#define EML_DebugLog(format, ...) [EMLLogger debugLog:[NSString stringWithFormat:format, ## __VA_ARGS__]];
#else
#define EML_DebugLog(format, ...)
#endif

NS_ASSUME_NONNULL_BEGIN

@interface EMLLogger : NSObject

#pragma mark - 本地调试日志
+ (void)debugLogWithFormat:(NSString *)format, ... NS_FORMAT_FUNCTION(1, 2);
+ (void)debugLog:(NSString *)msg;

@end

NS_ASSUME_NONNULL_END
