//
//  JKRInfluenceLvView.m
//  Neves_Example
//
//  Created by 胡怀刈 on 2024/8/30.
//

#import "JKRInfluenceLvView.h"
#import <Neves-Swift.h>

@interface JKRInfluenceLvView ()
@property (nonatomic, strong) UIImageView *imageView;
@property (nonatomic, strong) SVGAExPlayer *svgaPlayer;
@end

@implementation JKRInfluenceLvView

+ (CGFloat)getWidthWithHeight:(CGFloat)height {
    return height * (227.0 / 80.0);
}

+ (CGFloat)getHeightWithWidth:(CGFloat)width {
    return width * (80.0 / 227.0);
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    [self setupUI];
}

- (void)setupUI {
    self.backgroundColor = [UIColor clearColor];
    
    self.imageView = [[UIImageView alloc] init];
    self.imageView.backgroundColor = [UIColor clearColor];
    self.imageView.contentMode = UIViewContentModeScaleToFill;
    self.imageView.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:self.imageView];
    [NSLayoutConstraint activateConstraints:@[
        [self.imageView.topAnchor constraintEqualToAnchor:self.topAnchor],
        [self.imageView.leftAnchor constraintEqualToAnchor:self.leftAnchor],
        [self.imageView.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
        [self.imageView.rightAnchor constraintEqualToAnchor:self.rightAnchor],
    ]];
    
    self.svgaPlayer = [[SVGAExPlayer alloc] init];
    self.svgaPlayer.backgroundColor = [UIColor clearColor];
    self.svgaPlayer.contentMode = UIViewContentModeScaleToFill;
    self.svgaPlayer.userInteractionEnabled = NO;
    self.svgaPlayer.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:self.svgaPlayer];
    [NSLayoutConstraint activateConstraints:@[
        [self.svgaPlayer.topAnchor constraintEqualToAnchor:self.topAnchor],
        [self.svgaPlayer.leftAnchor constraintEqualToAnchor:self.leftAnchor],
        [self.svgaPlayer.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
        [self.svgaPlayer.rightAnchor constraintEqualToAnchor:self.rightAnchor],
    ]];
}

- (void)jkr_setIconWithInfluenceLevel:(NSInteger)level {
    [self jkr_setIconWithInfluenceLevel:level autoHide:YES];
}

- (void)jkr_setIconWithInfluenceLevel:(NSInteger)level autoHide:(BOOL)autoHide {
    // test
//    level = JPRandomNumber(1, 10);
    
    if (autoHide) self.hidden = level <= 0;
    
    if (level <= 0) {
        self.imageView.hidden = YES;
        self.imageView.image = nil;
        
        self.svgaPlayer.hidden = YES;
        [self.svgaPlayer cleanWithCompletion:nil];
        return;
    }
    
    // 9~10是svga
    if (level >= 9) {
        self.imageView.hidden = YES;
        self.imageView.image = nil;
        
        NSString *svgaName = [NSString stringWithFormat:@"svga_influence_icon_%zd", level < 10 ? level : 10];
        [self.svgaPlayer play:svgaName];
        self.svgaPlayer.hidden = NO;
        return;
    }
    
    // 1~8是图片
    self.imageView.image = [UIImage imageNamed:[NSString stringWithFormat:@"influence_icon_%zd", level]];
    self.imageView.hidden = NO;
    
    self.svgaPlayer.hidden = YES;
    [self.svgaPlayer cleanWithCompletion:nil];
}

@end
