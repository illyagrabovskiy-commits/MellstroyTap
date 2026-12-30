#import <UIKit/UIKit.h>

static BOOL menuVisible = NO;
static UIWindow *gWin = nil;
static UIView *gMenu = nil;

static void toggleMenu(void) {
    menuVisible = !menuVisible;
    if (gMenu) gMenu.hidden = !menuVisible;
}

static void setupMenu(void) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.0 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        if (gWin) return;

        UIWindowScene *scene = nil;
        for (UIScene *s in UIApplication.sharedApplication.connectedScenes) {
            if ([s isKindOfClass:UIWindowScene.class]) { scene = (UIWindowScene *)s; break; }
        }
        if (!scene) return;

        gWin = [[UIWindow alloc] initWithWindowScene:scene];
        gWin.frame = scene.coordinateSpace.bounds;
        gWin.windowLevel = UIWindowLevelAlert + 100;
        gWin.backgroundColor = UIColor.clearColor;
        gWin.rootViewController = [UIViewController new];
        gWin.hidden = NO;

        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        btn.frame = CGRectMake(30, 200, 55, 32);
        btn.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.55];
        btn.layer.cornerRadius = 8;
        [btn setTitle:@"BT" forState:UIControlStateNormal];
        [btn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
        btn.titleLabel.font = [UIFont boldSystemFontOfSize:14];
        [btn addAction:[UIAction actionWithHandler:^(UIAction *a){ toggleMenu(); }]
            forControlEvents:UIControlEventTouchUpInside];

        gMenu = [[UIView alloc] initWithFrame:CGRectMake(30, 240, 220, 300)];
        gMenu.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.8];
        gMenu.layer.cornerRadius = 12;
        gMenu.hidden = YES;

        [gWin.rootViewController.view addSubview:gMenu];
        [gWin.rootViewController.view addSubview:btn];
    });
}

%ctor {
    setupMenu();
}
