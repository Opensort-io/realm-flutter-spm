# realm 20.2.0 — Swift Package Manager patch

This is the published `realm` 20.2.0 Flutter package (pub.dev, Apache 2.0),
changed only so it builds with Swift Package Manager on iOS. Realm ships
CocoaPods only and is no longer maintained. Temporary: the app is moving off
Realm to Drift, after which this repo is retired.

Changes from 20.2.0:

- `ios/realm/Package.swift`: one Objective-C target (`realm`) plus the prebuilt
  `realm_dart.xcframework` as a binary target. Xcode embeds it at
  `Frameworks/realm_dart.framework`, which is where `realm_dart` opens it.
- `ios/realm/Sources/realm/`: the plugin class. It was a Swift class called
  from Objective-C; an SPM target cannot mix the two, so the same method channel
  is now written in Objective-C (`RealmPlugin.m`).
- `ios/realm.podspec`: repointed to the new layout; the build-time binary
  download is gone, the framework is kept in the repo.
- Linux, macOS and Windows are removed (mobile only). Android is unchanged.

Native libraries are the ones published in 20.2.0, unchanged.

Use from an app:

```yaml
realm:
  git:
    url: https://github.com/Opensort-io/realm-flutter-spm.git
    ref: v20.2.0-spm.2
```
