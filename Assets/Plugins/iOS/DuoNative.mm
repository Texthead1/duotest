#import <UIKit/UIKit.h>
#if __has_include(<UIKit/UIHingeInteraction.h>)
#import <UIKit/UIHingeInteraction.h>

typedef struct {
    float x;
    float y;
    float width;
    float height;
    bool isActive;
} DuoFoldRect;

@interface DuoNative : NSObject
@property (nonatomic, assign) DuoFoldRect foldRect;
@property (nonatomic, assign) float currentAngle;
@property (nonatomic, assign) int currentStatus;
+ (instancetype)sharedInstance;
- (void)startObserving;
- (DuoFoldRect)getCurrentFoldRect;
@end

@implementation DuoNative {
    UIHingeInteraction *_hingeInteraction;
}

+ (instancetype)sharedInstance {
    static DuoNative *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[self alloc] init];
        instance.foldRect = (DuoFoldRect){0,0,0,0,false};
        instance.currentAngle = 0.0f;
        instance.currentStatus = -1;
    });
    return instance;
}

- (UIWindow *)currentKeyWindow {
    for (UIScene *scene in [UIApplication sharedApplication].connectedScenes) {
        if (scene.activationState == UISceneActivationStateForegroundActive &&
            [scene isKindOfClass:[UIWindowScene class]]) {
            UIWindowScene *windowScene = (UIWindowScene *)scene;
            for (UIWindow *window in windowScene.windows) {
                if (window.isKeyWindow) return window;
            }
        }
    }
    return nil;
}

- (void)startObserving {
    UIWindow *keyWindow = [self currentKeyWindow];
    if (!keyWindow || !keyWindow.rootViewController) return;

    UIView *view = keyWindow.rootViewController.view;

    _hingeInteraction = [[UIHingeInteraction alloc]
        initWithUpdateHandler:^(UIHingeInteraction * _Nonnull interaction,
                                UIHingeInteractionUpdate * _Nonnull update) {
        if (update.hinge) {
            self.currentAngle = (float)update.hinge.angle;

            switch (update.hinge.status) {
                case UIHingeStatusClosed:        self.currentStatus = 0; break;
                case UIHingeStatusPartiallyOpen: self.currentStatus = 1; break;
                case UIHingeStatusFullyOpen:     self.currentStatus = 2; break;
                default:                         self.currentStatus = -1; break;
            }
        } else {
            self.currentAngle = 0.0f;
            self.currentStatus = -1;
        }
        [self updateFoldRegion];
    }];

    [view addInteraction:_hingeInteraction];
    [self updateFoldRegion];
}

- (void)updateFoldRegion {
    UIWindow *keyWindow = [self currentKeyWindow];
    if (!keyWindow || !keyWindow.rootViewController) return;
    UIView *view = keyWindow.rootViewController.view;
    if (@available(iOS 27.1, *)) {
        NSArray<UIViewReservedRegion *> *regions = [view reservedRegionsOfKind:[UIViewReservedRegionKind divisionRegionKind]];
            UIViewReservedRegion *region = regions.firstObject;
            CGRect frame = region.frame;
            self.foldRect = (DuoFoldRect){
                (float)frame.origin.x,
                (float)frame.origin.y,
                (float)frame.size.width,
                (float)frame.size.height,
                true
            };
        } else {
            self.foldRect = (DuoFoldRect){0,0,0,0,false};
        }
    }

- (DuoFoldRect)getCurrentFoldRect {
    return self.foldRect;
}@end
#endif  __has_include(<UIKit/UIHingeInteraction.h>) 

extern "C" {
    void _Init() {
    #if __has_include(<UIKit/UIHingeInteraction.h>)
        [[DuoNative sharedInstance] startObserving];
    #endif
    }

    DuoFoldRect _GetDuoFoldRegion() {
    #if __has_include(<UIKit/UIHingeInteraction.h>)
        return [[DuoNative sharedInstance] getCurrentFoldRect];
    #else
        return (DuoFoldRect){0,0,0,0,false};
    #endif
    }

    float _GetDuoHingeAngle() {
    #if __has_include(<UIKit/UIHingeInteraction.h>)
        return [DuoNative sharedInstance].currentAngle;
    #else
        return 0.0f;
    #endif
    }

    int _GetDuoHingeStatus() {
    #if __has_include(<UIKit/UIHingeInteraction.h>)
        return [DuoNative sharedInstance].currentStatus;
    #else
        return -1;
    #endif
    }
}