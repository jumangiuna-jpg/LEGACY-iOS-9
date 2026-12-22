#import <UIKit/UIKit.h>

@interface BrowserViewController : UIViewController
<UIWebViewDelegate>

@property(nonatomic,strong) UIWebView *webView;
@property(nonatomic,strong) UILabel *statusLabel;
@property(nonatomic,strong) UIButton *facebookButton;
@property(nonatomic,strong) UIButton *whatsappButton;
@property(nonatomic,strong) UIButton *youtubeButton;

@end

@implementation BrowserViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.title = @"LEGACY HOME";
    self.view.backgroundColor =
        [UIColor colorWithRed:0.95 green:0.96 blue:0.98 alpha:1];

    CGFloat width = self.view.bounds.size.width;

    self.statusLabel = [[UILabel alloc]
        initWithFrame:CGRectMake(10, 5, width - 20, 25)];

    self.statusLabel.text = @"LEGACY HOME 1.2";
    self.statusLabel.textAlignment = NSTextAlignmentCenter;
    self.statusLabel.font =
        [UIFont boldSystemFontOfSize:16];

    [self.view addSubview:self.statusLabel];

    self.facebookButton = [self createButton:@"Facebook"
        frame:CGRectZero
        action:@selector(openFacebook)];

    self.whatsappButton = [self createButton:@"WhatsApp"
        frame:CGRectZero
        action:@selector(openWhatsApp)];

    self.youtubeButton = [self createButton:@"YouTube"
        frame:CGRectZero
        action:@selector(openYouTube)];

    [self.view addSubview:self.facebookButton];
    [self.view addSubview:self.whatsappButton];
    [self.view addSubview:self.youtubeButton];

    self.webView = [[UIWebView alloc] initWithFrame:CGRectZero];

    self.webView.delegate = self;
    self.webView.scalesPageToFit = YES;
    self.webView.autoresizingMask =
        UIViewAutoresizingFlexibleWidth |
        UIViewAutoresizingFlexibleHeight;

    [self.view addSubview:self.webView];

    [self openFacebook];
}

- (UIButton *)createButton:(NSString *)title
    frame:(CGRect)frame
    action:(SEL)action {

    UIButton *button =
        [UIButton buttonWithType:UIButtonTypeSystem];

    button.frame = frame;
    [button setTitle:title forState:UIControlStateNormal];

    button.titleLabel.font =
        [UIFont boldSystemFontOfSize:13];

    button.backgroundColor = [UIColor whiteColor];

    [button addTarget:self
        action:action
        forControlEvents:UIControlEventTouchUpInside];

    return button;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    CGFloat width = self.view.bounds.size.width;
    CGFloat height = self.view.bounds.size.height;

    CGFloat buttonWidth = width / 3.0;

    self.statusLabel.frame =
        CGRectMake(5, 5, width - 10, 25);

    self.facebookButton.frame =
        CGRectMake(0, 35, buttonWidth, 45);

    self.whatsappButton.frame =
        CGRectMake(buttonWidth, 35, buttonWidth, 45);

    self.youtubeButton.frame =
        CGRectMake(buttonWidth * 2, 35,
                   width - buttonWidth * 2, 45);

    self.webView.frame =
        CGRectMake(0, 82, width, height - 82);
}

- (void)loadAddress:(NSString *)address {

    self.statusLabel.text = @"Cargando...";

    NSURL *url = [NSURL URLWithString:address];

    if (!url) {
        self.statusLabel.text = @"Direccion no valida";
        return;
    }

    NSURLRequest *request =
        [NSURLRequest requestWithURL:url
        cachePolicy:NSURLRequestReloadIgnoringLocalCacheData
        timeoutInterval:30];

    [self.webView loadRequest:request];
}

- (void)openFacebook {
    [self loadAddress:@"https://m.facebook.com/"];
}

- (void)openWhatsApp {
    [self loadAddress:@"https://web.whatsapp.com/"];
}

- (void)openYouTube {
    [self loadAddress:@"https://m.youtube.com/"];
}

- (void)webViewDidStartLoad:(UIWebView *)webView {
    self.statusLabel.text = @"Conectando...";
}

- (void)webViewDidFinishLoad:(UIWebView *)webView {
    self.statusLabel.text = @"LEGACY HOME 1.2";
}

- (void)webView:(UIWebView *)webView
didFailLoadWithError:(NSError *)error {

    if (error.code == NSURLErrorCancelled) {
        return;
    }

    self.statusLabel.text = @"Error de conexion";
}

@end

@interface AppDelegate : UIResponder
<UIApplicationDelegate>

@property(nonatomic,strong) UIWindow *window;

@end

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application
didFinishLaunchingWithOptions:(NSDictionary *)options {

    self.window = [[UIWindow alloc]
        initWithFrame:[[UIScreen mainScreen] bounds]];

    BrowserViewController *browser =
        [[BrowserViewController alloc] init];

    UINavigationController *navigation =
        [[UINavigationController alloc]
        initWithRootViewController:browser];

    self.window.rootViewController = navigation;

    [self.window makeKeyAndVisible];

    return YES;
}

@end

int main(int argc, char *argv[]) {

    @autoreleasepool {
        return UIApplicationMain(
            argc,
            argv,
            nil,
            NSStringFromClass([AppDelegate class])
        );
    }
}
