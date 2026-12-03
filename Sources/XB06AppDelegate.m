#import "XB06AppDelegate.h"
#import <WebKit/WebKit.h>

@implementation XB06AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];

    UIViewController *root = [[UIViewController alloc] init];
    WKWebView *web = [[WKWebView alloc] initWithFrame:self.window.bounds];
    web.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    web.scrollView.bounces = NO;
    web.scrollView.scrollEnabled = NO;
    web.opaque = NO;
    web.backgroundColor = [UIColor colorWithRed:4.0/255.0 green:8.0/255.0 blue:15.0/255.0 alpha:1.0];

    NSURL *url = [[NSBundle mainBundle] URLForResource:@"index" withExtension:@"html"];
    if (url) {
        NSString *html = [NSString stringWithContentsOfURL:url encoding:NSUTF8StringEncoding error:NULL];
        if (html) {
            [web loadHTMLString:html baseURL:[url URLByDeletingLastPathComponent]];
        }
    }

    root.view = web;
    self.window.rootViewController = root;
    [self.window makeKeyAndVisible];

    [application setStatusBarHidden:YES withAnimation:UIStatusBarAnimationNone];
    return YES;
}

@end
