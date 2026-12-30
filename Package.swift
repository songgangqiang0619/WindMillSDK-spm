// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillSDK",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "ToBidSDK", targets: ["ToBidCoreSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/sigmob-sdk/sigmob-adsdk-ios-spm.git", exact: "5.2.4")
    ],
    targets: [
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/40e39271b57dda15c94cb3730596349fd8a46e706b5a8be2a823203cfb617fc0/WindMillSDK.xcframework.zip", checksum: "40e39271b57dda15c94cb3730596349fd8a46e706b5a8be2a823203cfb617fc0"),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindSDK", package: "sigmob-adsdk-ios-spm")
        ], linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")])
    ]
)
