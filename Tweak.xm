#import <UIKit/UIKit.h>

static UIWindow *loginWindow;
static UIWindow *appWindow;
static UIView *menuPanel;
static NSString * const demoKey = @"SEER-2026";

static UIColor *SEERBackground(void) {
    return [UIColor colorWithRed:.055 green:.055 blue:.075 alpha:1];
}
static UIColor *SEERPurple(void) {
    return [UIColor colorWithRed:.56 green:.25 blue:.96 alpha:1];
}

@interface SEERLoginController : UIViewController
- (void)pasteKey;
- (void)unlockWithKey:(NSString *)key;
- (void)buildMenuOn:(UIWindow *)window;
- (void)toggleMenu;
@end

@implementation SEERLoginController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithWhite:0 alpha:.65];

    UIView *card = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 310, 225)];
    card.center = self.view.center;
    card.backgroundColor = SEERBackground();
    card.layer.cornerRadius = 17;
    card.layer.borderWidth = 1.5;
    card.layer.borderColor = SEERPurple().CGColor;
    [self.view addSubview:card];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(15, 20, 280, 38)];
    title.text = @"SEER ACCESS";
    title.textColor = UIColor.whiteColor;
    title.font = [UIFont boldSystemFontOfSize:22];
    title.textAlignment = NSTextAlignmentCenter;
    [card addSubview:title];

    UILabel *hint = [[UILabel alloc] initWithFrame:CGRectMake(18, 69, 274, 28)];
    hint.text = @"Copy your key, then tap below";
    hint.textColor = UIColor.lightGrayColor;
    hint.font = [UIFont systemFontOfSize:12];
    hint.textAlignment = NSTextAlignmentCenter;
    [card addSubview:hint];

    UIButton *pasteButton = [UIButton buttonWithType:UIButtonTypeSystem];
    pasteButton.frame = CGRectMake(22, 108, 266, 48);
    pasteButton.backgroundColor = SEERPurple();
    pasteButton.layer.cornerRadius = 9;
    [pasteButton setTitle:@"PASTE KEY" forState:UIControlStateNormal];
    [pasteButton setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    pasteButton.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    [pasteButton addTarget:self action:@selector(pasteKey) forControlEvents:UIControlEventTouchUpInside];
    [card addSubview:pasteButton];

    UILabel *brand = [[UILabel alloc] initWithFrame:CGRectMake(0, 178, 310, 22)];
    brand.text = @"@Seercheatz72";
    brand.textColor = UIColor.lightGrayColor;
    brand.textAlignment = NSTextAlignmentCenter;
    brand.font = [UIFont systemFontOfSize:11];
    [card addSubview:brand];
}

- (void)pasteKey {
    NSString *clipboardText = [UIPasteboard generalPasteboard].string;
    NSString *key = [clipboardText stringByTrimmingCharactersInSet:
                     [NSCharacterSet whitespaceAndNewlineCharacterSet]];

    if (key.length == 0) {
        UIAlertController *alert = [UIAlertController
            alertControllerWithTitle:@"Clipboard Empty"
            message:@"Copy your key first, then tap PASTE KEY."
            preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK"
                                                  style:UIAlertActionStyleDefault
                                                handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }

    [self unlockWithKey:key];
}

- (void)unlockWithKey:(NSString *)key {
    if (![key isEqualToString:demoKey]) {
        UIAlertController *alert = [UIAlertController
            alertControllerWithTitle:@"Invalid Key"
            message:@"The copied text does not match the demo key."
            preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK"
                                                  style:UIAlertActionStyleDefault
                                                handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }

    [loginWindow setHidden:YES];
    loginWindow.rootViewController = nil;
    loginWindow = nil;

    if (!appWindow) return;

    [appWindow makeKeyAndVisible];

    UITapGestureRecognizer *doubleTap =
        [[UITapGestureRecognizer alloc] initWithTarget:self
                                                action:@selector(toggleMenu)];
    doubleTap.numberOfTapsRequired = 2;
    doubleTap.cancelsTouchesInView = NO;
    [appWindow addGestureRecognizer:doubleTap];

    [self buildMenuOn:appWindow];
}

- (void)buildMenuOn:(UIWindow *)window {
    if (menuPanel) {
        menuPanel.hidden = NO;
        return;
    }

    UIView *panel = [[UIView alloc] initWithFrame:CGRectMake(18, 105, 300, 355)];
    panel.backgroundColor = SEERBackground();
    panel.layer.cornerRadius = 16;
    panel.layer.borderWidth = 1.5;
    panel.layer.borderColor = SEERPurple().CGColor;
    panel.clipsToBounds = YES;
    [window addSubview:panel];
    menuPanel = panel;

    UIView *side = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 94, 355)];
    side.backgroundColor = [UIColor colorWithWhite:.025 alpha:1];
    [panel addSubview:side];

    UILabel *logo = [[UILabel alloc] initWithFrame:CGRectMake(5, 16, 84, 30)];
    logo.text = @"SEER";
    logo.textColor = [UIColor colorWithRed:.65 green:.38 blue:1 alpha:1];
    logo.font = [UIFont boldSystemFontOfSize:22];
    logo.textAlignment = NSTextAlignmentCenter;
    [side addSubview:logo];

    NSArray *tabs = @[@"Aimbot", @"Visuals", @"Weapon", @"Misc", @"Settings"];
    CGFloat y = 65;
    for (NSString *tab in tabs) {
        UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(7, y, 80, 34)];
        label.text = tab;
        label.textColor = UIColor.whiteColor;
        label.textAlignment = NSTextAlignmentCenter;
        label.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
        label.backgroundColor = [UIColor colorWithWhite:1 alpha:.07];
        label.layer.cornerRadius = 7;
        label.clipsToBounds = YES;
        [side addSubview:label];
        y += 49;
    }

    UILabel *heading = [[UILabel alloc] initWithFrame:CGRectMake(108, 18, 180, 26)];
    heading.text = @"VISUAL SETTINGS";
    heading.textColor = UIColor.whiteColor;
    heading.font = [UIFont boldSystemFontOfSize:14];
    [panel addSubview:heading];

    NSArray *rows = @[@"Enable Overlay", @"Show Names", @"Show Distance",
                      @"Show Health", @"Performance Mode"];
    y = 62;
    for (NSString *row in rows) {
        UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(108, y, 140, 32)];
        label.text = row;
        label.textColor = [UIColor colorWithWhite:.9 alpha:1];
        label.font = [UIFont systemFontOfSize:11];
        [panel addSubview:label];

        UISwitch *toggle = [[UISwitch alloc] initWithFrame:CGRectMake(248, y, 45, 28)];
        toggle.transform = CGAffineTransformMakeScale(.7, .7);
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
    if (menuPanel) menuPanel.hidden = !menuPanel.hidden;
}

@end

%ctor {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)),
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

        // Keep a reference to the host app's own key window before presenting login.
        for (UIWindow *window in activeScene.windows) {
            if (window.isKeyWindow) {
                appWindow = window;
                break;
            }
        }
        if (!appWindow) return;

        loginWindow = [[UIWindow alloc] initWithWindowScene:activeScene];
        loginWindow.frame = activeScene.coordinateSpace.bounds;
        loginWindow.windowLevel = UIWindowLevelAlert + 1;
        loginWindow.rootViewController = [SEERLoginController new];
        [loginWindow makeKeyAndVisible];
    });
}
