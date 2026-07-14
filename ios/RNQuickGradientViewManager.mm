#ifndef RCT_NEW_ARCH_ENABLED

#import <React/RCTViewManager.h>
#import "RNQuickGradientView.h"

@interface RNQuickGradientViewManager : RCTViewManager
@end

@implementation RNQuickGradientViewManager

RCT_EXPORT_MODULE(RNQuickGradientView)

- (UIView *)view
{
  return [[RNQuickGradientView alloc] init];
}

RCT_EXPORT_VIEW_PROPERTY(colors, NSArray)
RCT_EXPORT_VIEW_PROPERTY(locations, NSArray)
RCT_CUSTOM_VIEW_PROPERTY(startX, CGFloat, RNQuickGradientView)
{
  CGPoint pt = view.startPoint;
  pt.x = json ? [RCTConvert CGFloat:json] : 0.5;
  view.startPoint = pt;
}
RCT_CUSTOM_VIEW_PROPERTY(startY, CGFloat, RNQuickGradientView)
{
  CGPoint pt = view.startPoint;
  pt.y = json ? [RCTConvert CGFloat:json] : 0.0;
  view.startPoint = pt;
}
RCT_CUSTOM_VIEW_PROPERTY(endX, CGFloat, RNQuickGradientView)
{
  CGPoint pt = view.endPoint;
  pt.x = json ? [RCTConvert CGFloat:json] : 0.5;
  view.endPoint = pt;
}
RCT_CUSTOM_VIEW_PROPERTY(endY, CGFloat, RNQuickGradientView)
{
  CGPoint pt = view.endPoint;
  pt.y = json ? [RCTConvert CGFloat:json] : 1.0;
  view.endPoint = pt;
}
RCT_EXPORT_VIEW_PROPERTY(useAngle, BOOL)
RCT_EXPORT_VIEW_PROPERTY(angle, CGFloat)
RCT_EXPORT_VIEW_PROPERTY(angleCenterX, CGFloat)
RCT_EXPORT_VIEW_PROPERTY(angleCenterY, CGFloat)

@end

#endif
