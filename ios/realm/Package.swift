// swift-tools-version: 5.9
// Opensort patch: realm 20.2.0 ships CocoaPods only and is no longer
// maintained, so this package lets Flutter build it with Swift Package
// Manager. Temporary until the app has moved off Realm (Drift migration).

import PackageDescription

let package = Package(
    name: "realm",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "realm", targets: ["realm"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "realm",
            dependencies: [
                "realm_dart",
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            cSettings: [
                .headerSearchPath("include/realm")
            ],
            linkerSettings: [
                .linkedLibrary("c++"),
                .linkedLibrary("z"),
                .linkedLibrary("compression"),
            ]
        ),
        // The Realm core library, prebuilt by Realm. Dart opens it at
        // Frameworks/realm_dart.framework, which is where Xcode embeds it.
        .binaryTarget(
            name: "realm_dart",
            path: "realm_dart.xcframework"
        ),
    ]
)
