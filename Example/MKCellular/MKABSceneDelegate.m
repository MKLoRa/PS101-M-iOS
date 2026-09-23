//
//  MKABSceneDelegate.m
//  MKCellular_Example
//
//  Created by aa on 2026/9/23.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKABSceneDelegate.h"

#import "MKABScanController.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    if (![scene isKindOfClass:[UIWindowScene class]]) {
        return;
    }
    UIWindowScene *windowScene = (UIWindowScene *)scene;
    self.window = [[UIWindow alloc] initWithWindowScene:windowScene];
    self.window.backgroundColor = [UIColor whiteColor];
    MKADScanController *vc = [[MKADScanController alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:vc];
    self.window.rootViewController = nav;
    [self.window makeKeyAndVisible];
}

@end
