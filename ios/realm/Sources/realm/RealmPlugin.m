////////////////////////////////////////////////////////////////////////////////
//
// Copyright 2021 Realm Inc.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//
////////////////////////////////////////////////////////////////////////////////

// Opensort patch: the plugin was a Swift class (SwiftRealmPlugin) called from
// this file. A Swift Package Manager target cannot mix Swift with Objective-C,
// so the same method channel is written here directly.

#import "RealmPlugin.h"
#import <UIKit/UIKit.h>

@implementation RealmPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  FlutterMethodChannel* channel =
      [FlutterMethodChannel methodChannelWithName:@"realm"
                                  binaryMessenger:[registrar messenger]];
  RealmPlugin* instance = [[RealmPlugin alloc] init];
  [registrar addMethodCallDelegate:instance channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
  result([@"iOS " stringByAppendingString:[[UIDevice currentDevice] systemVersion]]);
}

@end
