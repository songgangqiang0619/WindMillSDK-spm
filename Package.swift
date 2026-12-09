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
        .binaryTarget(name: "WindMillSDK", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/37e9575d3d03586d9a4870bebfc5537ea025f73e25fdc055743c1db53896925c/WindMillSDK.xcframework.zip", checksum: "37e9575d3d03586d9a4870bebfc5537ea025f73e25fdc055743c1db53896925c"),
        .target(name: "ToBidCoreSupport", dependencies: [
            .target(name: "WindMillSDK"),
            .product(name: "WindSDK", package: "sigmob-adsdk-ios-spm")
        ], linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("sqlite3")])
    ]
)
