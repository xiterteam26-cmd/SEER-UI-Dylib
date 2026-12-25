#import <UIKit/UIKit.h>

static UIWindow *loginWindow;
static UIView *menuPanel;
static NSString * const demoKey = @"SEER-2026"; // Demo key only.

@interface SEERLoginController : UIViewController
@end

@implementation SEERLoginController
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0 alpha:0.65];

    UIView *card = [[UIView alloc] initWithFrame:CGRectMake(0,0,310,225)];
    card.center = self.view.center;
    card.backgroundColor = [UIColor colorWithRed:.055 green:.055 blue:.075 alpha:1];
    card.layer.cornerRadius = 17;
    card.layer.borderWidth = 1.5;
    card.layer.borderColor = [UIColor colorWithRed:.56 green:.25 blue:.96 alpha:1].CGColor;
    [self.view addSubview:card];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(15,18,280,35)];
    title.text = @"SEER ACCESS"; title.textColor = UIColor.whiteColor;
    title.font = [UIFont boldSystemFontOfSize:22]; title.textAlignment = NSTextAlignmentCenter;
    [card addSubview:title];

    UITextField *field = [[UITextField alloc] initWithFrame:CGRectMake(22,75,266,42)];
    field.tag = 51; field.placeholder = @"Enter demo key"; field.textColor = UIColor.whiteColor;
    field.textAlignment = NSTextAlignmentCenter; field.autocapitalizationType = UITextAutocapitalizationTypeAllCharacters;
    field.backgroundColor = [UIColor colorWithWhite:1 alpha:.08]; field.layer.cornerRadius = 8;
    [card addSubview:field];

    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.frame = CGRectMake(22,133,266,42); button.backgroundColor = [UIColor colorWithRed:.56 green:.25 blue:.96 alpha:1];
    button.layer.cornerRadius = 8; [button setTitle:@"UNLOCK" forState:UIControlStateNormal];
    [button setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    [button addTarget:self action:@selector(unlock) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:button];

    UILabel *brand = [[UILabel alloc] initWithFrame:CGRectMake(0,188,310,20)];
    brand.text = @"@Seercheatz72"; brand.textColor = UIColor.lightGrayColor;
    brand.textAlignment = NSTextAlignmentCenter; brand.font = [UIFont systemFontOfSize:11];
    [card addSubview:brand];
}
- (void)unlock {
    UITextField *field = [self.view viewWithTag:51];
    if (![field.text isEqualToString:demoKey]) {
        UIAlertController *a = [UIAlertController alertControllerWithTitle:@"Invalid Key" message:@"Please check the demo key." preferredStyle:UIAlertControllerStyleAlert];
        [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:a animated:YES completion:nil]; return;
    }
    [loginWindow setHidden:YES]; loginWindow = nil;
    UIWindow *app = UIApplication.sharedApplication.keyWindow;
    if (!app) {
        for (UIScene *s in UIApplication.sharedApplication.connectedScenes)
            if ([s isKindOfClass:UIWindowScene.class] && s.activationState == UISceneActivationStateForegroundActive)
                for (UIWindow *w in ((UIWindowScene *)s).windows) if (w.isKeyWindow) app = w;
    }
    if (!app) return;
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(toggleMenu)];
    tap.numberOfTapsRequired = 2; tap.cancelsTouchesInView = NO; [app addGestureRecognizer:tap];
    [self buildMenuOn:app];
}
- (void)buildMenuOn:(UIWindow *)window {
    UIView *p = [[UIView alloc] initWithFrame:CGRectMake(18,105,300,355)];
    p.backgroundColor = [UIColor colorWithRed:.055 green:.055 blue:.075 alpha:1];
    p.layer.cornerRadius = 16; p.layer.borderWidth = 1.5;
    p.layer.borderColor = [UIColor colorWithRed:.56 green:.25 blue:.96 alpha:1].CGColor;
    p.clipsToBounds = YES; [window addSubview:p]; menuPanel = p;

    UIView *side = [[UIView alloc] initWithFrame:CGRectMake(0,0,94,355)];
    side.backgroundColor = [UIColor colorWithWhite:.025 alpha:1]; [p addSubview:side];
    UILabel *logo = [[UILabel alloc] initWithFrame:CGRectMake(5,16,84,30)];
    logo.text = @"SEER"; logo.textColor = [UIColor colorWithRed:.65 green:.38 blue:1 alpha:1];
    logo.font = [UIFont boldSystemFontOfSize:22]; logo.textAlignment = NSTextAlignmentCenter; [side addSubview:logo];

    NSArray *tabs = @[@"Aimbot",@"Visuals",@"Weapon",@"Misc",@"Settings"];
    CGFloat y = 65;
    for (NSString *t in tabs) {
        UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(7,y,80,34)];
        l.text = t; l.textColor = UIColor.whiteColor; l.textAlignment = NSTextAlignmentCenter;
        l.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
        l.backgroundColor = [UIColor colorWithWhite:1 alpha:.07]; l.layer.cornerRadius = 7; l.clipsToBounds = YES;
        [side addSubview:l]; y += 49;
    }
    UILabel *head = [[UILabel alloc] initWithFrame:CGRectMake(108,18,180,26)];
    head.text = @"VISUAL SETTINGS"; head.textColor = UIColor.whiteColor;
    head.font = [UIFont boldSystemFontOfSize:14]; [p addSubview:head];

    NSArray *rows = @[@"Enable Overlay",@"Show Names",@"Show Distance",@"Show Health",@"Performance Mode"];
    y = 62;
    for (NSString *row in rows) {
        UILabel *l = [[UILabel alloc] initWithFrame:CGRectMake(108,y,140,32)];
        l.text = row; l.textColor = [UIColor colorWithWhite:.9 alpha:1]; l.font = [UIFont systemFontOfSize:11];
        [p addSubview:l];
        UISwitch *sw = [[UISwitch alloc] initWithFrame:CGRectMake(248,y,45,28)];
        sw.transform = CGAffineTransformMakeScale(.7,.7); sw.onTintColor = [UIColor colorWithRed:.56 green:.25 blue:.96 alpha:1];
        [p addSubview:sw]; y += 49;
    }
    UILabel *foot = [[UILabel alloc] initWithFrame:CGRectMake(108,322,180,18)];
    foot.text = @"@Seercheatz72  •  UI DEMO"; foot.textColor = UIColor.grayColor;
    foot.font = [UIFont systemFontOfSize:9]; [p addSubview:foot];
}
- (void)toggleMenu { menuPanel.hidden = !menuPanel.hidden; }
@end

%ctor {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1*NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        UIWindowScene *scene = nil;
        for (UIScene *s in UIApplication.sharedApplication.connectedScenes)
            if ([s isKindOfClass:UIWindowScene.class] && s.activationState == UISceneActivationStateForegroundActive) { scene = (UIWindowScene *)s; break; }
        if (!scene) return;
        loginWindow = [[UIWindow alloc] initWithWindowScene:scene];
        loginWindow.frame = scene.coordinateSpace.bounds;
        loginWindow.windowLevel = UIWindowLevelAlert + 1;
        loginWindow.rootViewController = [SEERLoginController new];
        [loginWindow makeKeyAndVisible];
    });
}
