//
//  JKRCSSSRemoteModel+Extension.m
//  Neves_Example
//
//  Created by aa on 2025/12/3.
//

#import "JKRCSSSRemoteModel+Extension.h"
#import <objc/runtime.h>

@implementation JKRCSSSRemoteModel (Extension)

- (void)setEml_mirrorUrl:(NSString *)eml_mirrorUrl {
    objc_setAssociatedObject(self, @selector(eml_mirrorUrl), eml_mirrorUrl, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (NSString *)eml_mirrorUrl {
    return objc_getAssociatedObject(self, _cmd);
}

@end
