//
//  EMLLogger.m
//  Neves_Example
//
//  Created by Emily Huang on 2023/11/27.
//

#import "EMLLogger.h"

#ifdef DEBUG
#import <os/log.h>
#endif

@implementation EMLLogger

#ifdef DEBUG
static const char *logger_subsystem_ = "com.neves.logger";
static const char *logger_category_ = "JPDebug";
+ (os_log_t)logger {
    static os_log_t logger_ = nil;
    if (!logger_) {
        logger_ = os_log_create(logger_subsystem_, logger_category_);
    }
    return logger_;
}
#endif

#pragma mark - 本地调试日志
+ (void)debugLogWithFormat:(NSString *)format, ... {
#ifdef DEBUG
    va_list args;
    va_start(args, format);
    [self debugLog:[[NSString alloc] initWithFormat:format arguments:args]];
    va_end(args);
#endif
}

+ (void)debugLog:(NSString *)msg {
#ifdef DEBUG
//    NSString *dateStr = [[JPConstant hhmmssSSFormatter] stringFromDate:[NSDate date]];
    // -------------- old log --------------
//    printf("jpjpjp [%s]: %s\n", [dateStr UTF8String], [msg UTF8String]);
    // -------------- new log --------------
//    os_log_debug([self logger], "jpjpjp [%s]: %s\n", [dateStr UTF8String], [msg UTF8String]);
    os_log_debug([self logger], "jpjpjp: %s\n", [msg UTF8String]);
#endif
}

@end
