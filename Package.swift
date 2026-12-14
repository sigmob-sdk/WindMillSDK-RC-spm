// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillSDK",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "ToBidSDK", targets: ["ToBidCoreSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/sigmob-sdk/sigmob-adsdk-ios-spm.git", exact: "5.2.1")
    ],
    targets: [
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/0c33e6aae0fd9cb48afdcd8879c19bab8a23a435321fe4a06512087196b4780c/WindMillSDK.xcframework.zip", checksum: "0c33e6aae0fd9cb48afdcd8879c19bab8a23a435321fe4a06512087196b4780c"),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindSDK", package: "sigmob-adsdk-ios-spm")
        ], linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")])
    ]
)
