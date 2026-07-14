#import "RNQuickGradientView.h"

#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

#ifdef RCT_NEW_ARCH_ENABLED

#import <React/RCTConversions.h>
#import <React/RCTFabricComponentsPlugins.h>
#import <react/renderer/components/RNQuickGradientSpec/ComponentDescriptors.h>
#import <react/renderer/components/RNQuickGradientSpec/Props.h>

using namespace facebook::react;

@implementation RNQuickGradientView {
  CAGradientLayer *_gradientLayer;
  NSArray<NSNumber *> *_colors;
  NSArray<NSNumber *> *_locations;
  CGFloat _startX;
  CGFloat _startY;
  CGFloat _endX;
  CGFloat _endY;
  BOOL _useAngle;
  CGFloat _angle;
  CGFloat _angleCenterX;
  CGFloat _angleCenterY;
}

+ (ComponentDescriptorProvider)componentDescriptorProvider
{
  return concreteComponentDescriptorProvider<RNQuickGradientViewComponentDescriptor>();
}

- (instancetype)initWithFrame:(CGRect)frame
{
  if (self = [super initWithFrame:frame]) {
    static const auto defaultProps = std::make_shared<const RNQuickGradientViewProps>();
    _props = defaultProps;

    _gradientLayer = [CAGradientLayer layer];
    _gradientLayer.frame = self.bounds;
    [self.layer insertSublayer:_gradientLayer atIndex:0];

    _startX = 0.5;
    _startY = 0.0;
    _endX = 0.5;
    _endY = 1.0;
    _useAngle = NO;
    _angle = 0;
    _angleCenterX = 0.5;
    _angleCenterY = 0.5;
  }
  return self;
}

- (void)layoutSubviews
{
  [super layoutSubviews];
  _gradientLayer.frame = self.bounds;
}

- (void)updateProps:(const Props::Shared &)props oldProps:(const Props::Shared &)oldProps
{
  const auto &newViewProps = *std::static_pointer_cast<const RNQuickGradientViewProps>(props);

  // Colors
  NSMutableArray *cgColors = [NSMutableArray new];
  for (const auto &color : newViewProps.colors) {
    UIColor *uiColor = RCTUIColorFromSharedColor(
      facebook::react::SharedColor(std::make_shared<facebook::react::Color>(
        facebook::react::colorFromComponents({
          .red = (float)((color >> 16) & 0xFF) / 255.0f,
          .green = (float)((color >> 8) & 0xFF) / 255.0f,
          .blue = (float)(color & 0xFF) / 255.0f,
          .alpha = (float)((color >> 24) & 0xFF) / 255.0f
        })
      ))
    );
    if (uiColor) {
      [cgColors addObject:(id)uiColor.CGColor];
    }
  }
  _gradientLayer.colors = cgColors;

  // Locations
  if (!newViewProps.locations.empty()) {
    NSMutableArray *locs = [NSMutableArray new];
    for (const auto &loc : newViewProps.locations) {
      [locs addObject:@(loc)];
    }
    _gradientLayer.locations = locs;
  } else {
    _gradientLayer.locations = nil;
  }

  _startX = newViewProps.startX;
  _startY = newViewProps.startY;
  _endX = newViewProps.endX;
  _endY = newViewProps.endY;
  _useAngle = newViewProps.useAngle;
  _angle = newViewProps.angle;
  _angleCenterX = newViewProps.angleCenterX;
  _angleCenterY = newViewProps.angleCenterY;

  if (_useAngle) {
    [self applyAngleGradient];
  } else {
    _gradientLayer.startPoint = CGPointMake(_startX, _startY);
    _gradientLayer.endPoint = CGPointMake(_endX, _endY);
  }

  [super updateProps:props oldProps:oldProps];
}

- (void)applyAngleGradient
{
  CGFloat angleRad = _angle * M_PI / 180.0;
  CGFloat dx = cos(angleRad - M_PI_2);
  CGFloat dy = sin(angleRad - M_PI_2);

  // Normalize to [0,1] range based on angle center
  CGFloat startX = _angleCenterX - dx * 0.5;
  CGFloat startY = _angleCenterY - dy * 0.5;
  CGFloat endX = _angleCenterX + dx * 0.5;
  CGFloat endY = _angleCenterY + dy * 0.5;

  _gradientLayer.startPoint = CGPointMake(startX, startY);
  _gradientLayer.endPoint = CGPointMake(endX, endY);
}

Class<RCTComponentViewProtocol> RNQuickGradientViewCls(void)
{
  return RNQuickGradientView.class;
}

@end

#else

// Old Architecture fallback
@implementation RNQuickGradientView {
  CAGradientLayer *_gradientLayer;
}

+ (Class)layerClass
{
  return [CAGradientLayer class];
}

- (instancetype)initWithFrame:(CGRect)frame
{
  if (self = [super initWithFrame:frame]) {
    _gradientLayer = (CAGradientLayer *)self.layer;
    _startPoint = CGPointMake(0.5, 0.0);
    _endPoint = CGPointMake(0.5, 1.0);
    _useAngle = NO;
    _angle = 0;
    _angleCenterX = 0.5;
    _angleCenterY = 0.5;
  }
  return self;
}

- (void)setColors:(NSArray<UIColor *> *)colors
{
  _colors = colors;
  NSMutableArray *cgColors = [NSMutableArray new];
  for (UIColor *color in colors) {
    [cgColors addObject:(id)color.CGColor];
  }
  _gradientLayer.colors = cgColors;
}

- (void)setLocations:(NSArray<NSNumber *> *)locations
{
  _locations = locations;
  _gradientLayer.locations = locations;
}

- (void)setStartPoint:(CGPoint)startPoint
{
  _startPoint = startPoint;
  if (!_useAngle) {
    _gradientLayer.startPoint = startPoint;
  }
}

- (void)setEndPoint:(CGPoint)endPoint
{
  _endPoint = endPoint;
  if (!_useAngle) {
    _gradientLayer.endPoint = endPoint;
  }
}

- (void)setUseAngle:(BOOL)useAngle
{
  _useAngle = useAngle;
  [self updateGradientDirection];
}

- (void)setAngle:(CGFloat)angle
{
  _angle = angle;
  if (_useAngle) {
    [self updateGradientDirection];
  }
}

- (void)setAngleCenterX:(CGFloat)angleCenterX
{
  _angleCenterX = angleCenterX;
  if (_useAngle) {
    [self updateGradientDirection];
  }
}

- (void)setAngleCenterY:(CGFloat)angleCenterY
{
  _angleCenterY = angleCenterY;
  if (_useAngle) {
    [self updateGradientDirection];
  }
}

- (void)updateGradientDirection
{
  if (_useAngle) {
    CGFloat angleRad = _angle * M_PI / 180.0;
    CGFloat dx = cos(angleRad - M_PI_2);
    CGFloat dy = sin(angleRad - M_PI_2);
    _gradientLayer.startPoint = CGPointMake(_angleCenterX - dx * 0.5, _angleCenterY - dy * 0.5);
    _gradientLayer.endPoint = CGPointMake(_angleCenterX + dx * 0.5, _angleCenterY + dy * 0.5);
  } else {
    _gradientLayer.startPoint = _startPoint;
    _gradientLayer.endPoint = _endPoint;
  }
}

@end

#endif
