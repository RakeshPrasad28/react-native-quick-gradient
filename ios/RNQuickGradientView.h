#ifdef RCT_NEW_ARCH_ENABLED

#import <React/RCTViewComponentView.h>
#import <UIKit/UIKit.h>

@interface RNQuickGradientView : RCTViewComponentView
@end

#else

#import <UIKit/UIKit.h>

@interface RNQuickGradientView : UIView

@property (nonatomic, copy) NSArray<UIColor *> *colors;
@property (nonatomic, copy) NSArray<NSNumber *> *locations;
@property (nonatomic, assign) CGPoint startPoint;
@property (nonatomic, assign) CGPoint endPoint;
@property (nonatomic, assign) BOOL useAngle;
@property (nonatomic, assign) CGFloat angle;
@property (nonatomic, assign) CGFloat angleCenterX;
@property (nonatomic, assign) CGFloat angleCenterY;

@end

#endif
