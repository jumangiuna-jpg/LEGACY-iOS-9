#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>

@interface Browser : UIViewController <WKNavigationDelegate>
@property(nonatomic,strong) WKWebView *web;
@end

@implementation Browser

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor =
    [UIColor colorWithRed:0.06 green:0.09 blue:0.16 alpha:1];

    self.web = [[WKWebView alloc] initWithFrame:CGRectZero];
    self.web.navigationDelegate = self;
    self.web.translatesAutoresizingMaskIntoConstraints = NO;

    [self.view addSubview:self.web];

    [NSLayoutConstraint activateConstraints:@[
        [self.web.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.web.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [self.web.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.web.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor]
    ]];

    [self showHome];
}

- (void)showHome {
    NSString *html =
    @"<html><head><meta name='viewport' content='width=device-width,initial-scale=1'>"
    "<style>"
    "body{background:#101827;color:white;font-family:Arial;text-align:center;padding:20px}"
    "h1{color:#52b6ff;font-size:32px}"
    "a{display:block;background:#2563eb;color:white;padding:20px;"
    "margin:18px;border-radius:14px;text-decoration:none;font-size:20px}"
    "</style></head><body>"
    "<h1>LEGACY HOME</h1>"
    "<p>Tu centro de aplicaciones</p>"
    "<a href='https://www.facebook.com/'>Facebook</a>"
    "<a href='https://web.whatsapp.com/'>WhatsApp Web</a>"
    "<a href='https://m.youtube.com/'>YouTube</a>"
    "<a href='https://www.google.com/'>Google</a>"
    "</body></html>";

    [self.web loadHTMLString:html baseURL:nil];
}

@end

@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property(nonatomic,strong) UIWindow *window;
@end

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application
didFinishLaunchingWithOptions:(NSDictionary *)options {

    self.window = [[UIWindow alloc] initWithFrame:
                   [[UIScreen mainScreen] bounds]];

    self.window.rootViewController = [[Browser alloc] init];
    [self.window makeKeyAndVisible];

    return YES;
}
@end

int main(int argc, char *argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil,
                                 NSStringFromClass([AppDelegate class]));
    }
}
