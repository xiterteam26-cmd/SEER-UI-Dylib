#import <UIKit/UIKit.h>

static UIWindow *loginWindow;
static UIWindow *appWindow;
static UIView *menuPanel;
static UIViewController *loginController;

static NSString * const demoKey = @"SEER-2026";

static UIColor *SEERBackground(void) {
    return [UIColor colorWithRed:0.055 green:0.055 blue:0.075 alpha:1];
}

static UIColor *SEERPurple(void) {
    return [UIColor colorWithRed:0.56 green:0.25 blue:0.96 alpha:1];
}

@interface SEERController : UIViewController
- (void)showMenu;
- (void)toggleMenu;
@end

@implementation SEERController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = [UIColor colorWithWhite:0 alpha:0.65];

    UIView *card = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 310, 225)];
    card.center = self.view.center;
    card.backgroundColor = SEERBackground();
    card.layer.cornerRadius = 17;
    card.layer.borderWidth = 1.5;
    card.layer.borderColor = SEERPurple().CGColor;
    [self.view addSubview:card];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(15, 18, 280, 35)];
    title.text = @"SEER ACCESS";
    title.textColor = UIColor.whiteColor;
    title.font = [UIFont boldSystemFontOfSize:22];
    title.textAlignment = NSTextAlignmentCenter;
    [card addSubview:title];

    UITextField *field = [[UITextField alloc] initWithFrame:CGRectMake(22, 75, 266, 42)];
    field.tag = 51;
    field.placeholder = @"Enter demo key";
    field.textColor = UIColor.whiteColor;
    field.textAlignment = NSTextAlignmentCenter;
    field.autocapitalizationType = UITextAutocapitalizationTypeAllCharacters;
    field.backgroundColor = [UIColor colorWithWhite:1 alpha:0.08];
    field.layer.cornerRadius = 8;
    [card addSubview:field];

    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.frame = CGRectMake(22, 133, 266, 42);
    button.backgroundColor = SEERPurple();
    button.layer.cornerRadius = 8;
    [button setTitle:@"UNLOCK" forState:UIControlStateNormal];
    [button setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    [button addTarget:self action:@selector(unlock) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:button];

    UILabel *brand = [[UILabel alloc] initWithFrame:CGRectMake(0, 188, 310, 20)];
    brand.text = @"@Seercheatz72";
    brand.textColor = UIColor.lightGrayColor;
    brand.textAlignment = NSTextAlignmentCenter;
    brand.font = [UIFont systemFontOfSize:11];
    [card addSubview:brand];
}

- (void)unlock {

    UITextField *field = [self.view viewWithTag:51];

    if (![field.text isEqualToString:demoKey]) {

        UIAlertController *alert =
        [UIAlertController alertControllerWithTitle:@"Invalid Key"
                                            message:@"Please check your demo key."
                                     preferredStyle:UIAlertControllerStyleAlert];

        [alert addAction:
         [UIAlertAction actionWithTitle:@"OK"
                                  style:UIAlertActionStyleDefault
                                handler:nil]];

        [self presentViewController:alert animated:YES completion:nil];
        return;
    }

    [loginWindow setHidden:YES];
    [loginWindow resignKeyWindow];

    if (appWindow) {
        [appWindow makeKeyAndVisible];

        UITapGestureRecognizer *doubleTap =
        [[UITapGestureRecognizer alloc] initWithTarget:self
                                                action:@selector(toggleMenu)];

        doubleTap.numberOfTapsRequired = 2;
        doubleTap.cancelsTouchesInView = NO;

        [appWindow addGestureRecognizer:doubleTap];

        [self showMenu];
    }
}

- (void)showMenu {

    if (menuPanel) {
        menuPanel.hidden = NO;
        return;
    }

    if (!appWindow) return;

    UIView *panel = [[UIView alloc] initWithFrame:CGRectMake(18, 105, 300, 355)];

    panel.backgroundColor = SEERBackground();
    panel.layer.cornerRadius = 16;
    panel.layer.borderWidth = 1.5;
    panel.layer.borderColor = SEERPurple().CGColor;
    panel.clipsToBounds = YES;

    [appWindow addSubview:panel];
    menuPanel = panel;

    UIView *sidebar = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 94, 355)];
    sidebar.backgroundColor = [UIColor colorWithWhite:0.025 alpha:1];
    [panel addSubview:sidebar];

    UILabel *logo = [[UILabel alloc] initWithFrame:CGRectMake(5, 16, 84, 30)];
    logo.text = @"SEER";
    logo.textColor = SEERPurple();
    logo.font = [UIFont boldSystemFontOfSize:22];
    logo.textAlignment = NSTextAlignmentCenter;
    [sidebar addSubview:logo];

    NSArray *tabs = @[
        @"Aimbot",
        @"Visuals",
        @"Weapon",
        @"Misc",
        @"Settings"
    ];

    CGFloat y = 65;

    for (NSString *tab in tabs) {

        UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(7, y, 80, 34)];

        label.text = tab;
        label.textColor = UIColor.whiteColor;
        label.textAlignment = NSTextAlignmentCenter;
        label.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];

        label.backgroundColor = [UIColor colorWithWhite:1 alpha:0.07];
        label.layer.cornerRadius = 7;
        label.clipsToBounds = YES;

        [sidebar addSubview:label];

        y += 49;
    }

    UILabel *heading = [[UILabel alloc] initWithFrame:CGRectMake(108, 18, 180, 26)];

    heading.text = @"VISUAL SETTINGS";
    heading.textColor = UIColor.whiteColor;
    heading.font = [UIFont boldSystemFontOfSize:14];

    [panel addSubview:heading];

    NSArray *rows = @[
        @"Enable Overlay",
        @"Show Names",
        @"Show Distance",
        @"Show Health",
        @"Performance Mode"
    ];

    y = 62;

    for (NSString *row in rows) {

        UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(108, y, 140, 32)];

        label.text = row;
        label.textColor = [UIColor colorWithWhite:0.9 alpha:1];
        label.font = [UIFont systemFontOfSize:11];

        [panel addSubview:label];

        UISwitch *toggle = [[UISwitch alloc] initWithFrame:CGRectMake(248, y, 45, 28)];

        toggle.transform = CGAffineTransformMakeScale(0.7, 0.7);
        toggle.onTintColor = SEERPurple();

        [panel addSubview:toggle];

        y += 49;
    }

    UILabel *footer = [[UILabel alloc] initWithFrame:CGRectMake(108, 322, 180, 18)];

    footer.text = @"@Seercheatz72  •  UI DEMO";
    footer.textColor = UIColor.grayColor;
    footer.font = [UIFont systemFontOfSize:9];

    [panel addSubview:footer];
}

- (void)toggleMenu {

    if (!menuPanel) {
        [self showMenu];
        return;
    }

    menuPanel.hidden = !menuPanel.hidden;
}

@end

%ctor {

    dispatch_after(
        dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)),
        dispatch_get_main_queue(), ^{

        UIWindowScene *activeScene = nil;

        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {

            if ([scene isKindOfClass:UIWindowScene.class] &&
                scene.activationState == UISceneActivationStateForegroundActive) {

                activeScene = (UIWindowScene *)scene;
                break;
            }
        }

        if (!activeScene) return;

        for (UIWindow *window in activeScene.windows) {

            if (window.isKeyWindow) {
                appWindow = window;
                break;
            }
        }

        if (!appWindow) return;

        loginController = [SEERController new];

        loginWindow = [[UIWindow alloc] initWithWindowScene:activeScene];

        loginWindow.frame = activeScene.coordinateSpace.bounds;
        loginWindow.windowLevel = UIWindowLevelAlert + 1;
        loginWindow.rootViewController = loginController;

        [loginWindow makeKeyAndVisible];
    });
}
