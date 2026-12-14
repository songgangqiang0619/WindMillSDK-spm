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
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/37eba095b3337a48580d82449080146451f49202354d3850790d49182a9a474a/WindMillSDK.xcframework.zip", checksum: "37eba095b3337a48580d82449080146451f49202354d3850790d49182a9a474a"),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindSDK", package: "sigmob-adsdk-ios-spm")
        ], linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")])
    ]
)
