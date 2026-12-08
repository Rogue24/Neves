//
//  JKRCSSSRemoteModel.m
//  Neves_Example
//
//  Created by aa on 2025/11/26.
//

#import "JKRCSSSRemoteModel.h"
#import <UIKit/UIKit.h>

@implementation JKRCSSSRemoteModel
{
    NSString *_identity;
}

- (void)setUrl:(NSString *)url {
    _url = url;
    _identity = nil;
}

- (void)setFrameCount:(NSInteger)frameCount {
    _frameCount = frameCount;
    _identity = nil;
}

- (void)setFrameSize:(CGSize)frameSize {
    _frameSize = frameSize;
    _identity = nil;
}

- (void)setDuration:(CFTimeInterval)duration {
    _duration = duration;
    _identity = nil;
}

- (void)setFramesPerRow:(NSInteger)framesPerRow {
    _framesPerRow = framesPerRow;
    _identity = nil;
}

- (NSString *)identity {
    if (_identity) {
        return _identity;
    }
    
    if (!self.url) {
        _identity = nil;
        return @"";
    }
    
    // 以 URL + 帧参数作为请求唯一键，避免“同 URL 不同帧参数”被误判相同
    NSString *identity = [NSString stringWithFormat:@"%@|%ld|%@|%.3f|%ld",
                          self.url,
                          (long)self.frameCount,
                          NSStringFromCGSize(self.frameSize),
                          self.duration,
                          (long)self.framesPerRow];
    
    _identity = identity;
    return identity;
}

@end
