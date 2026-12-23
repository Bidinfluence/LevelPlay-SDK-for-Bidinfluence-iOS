// swift-tools-version:6.0
// LevelPlay custom adapter. The core SDK is bidinfluence-sdk-ios, not a copy in this repo.
import PackageDescription

let package = Package(
    name: "LevelPlayMediationBidinfluenceAdapter",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "LevelPlayMediationBidinfluenceAdapter",
            targets: ["LevelPlayMediationBidinfluenceAdapter"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/Bidinfluence/bidinfluence-sdk-ios.git", from: "1.0.0")
    ],
    targets: [
        // `bidinfluenceSdk` is the CocoaPods module (`import bidinfluenceSdk` inside `#if canImport(IronSource)`).
        // Linking the SPM product here does not compile: bidinfluence-sdk-ios 1.0.0 sets Swift 6 and iOS 13,
        // and current Xcode then fails on `NetworkManager.shared` or on `SKAdNetworkManager` (iOS 14+).
        .target(
            name: "LevelPlayMediationBidinfluenceAdapter",
            dependencies: [],
            path: "Sources/LevelPlayMediationBidinfluenceAdapter",
            resources: [
                .copy("PrivacyInfo.xcprivacy")
            ]
        ),
        .testTarget(
            name: "LevelPlayMediationBidinfluenceAdapterTests",
            dependencies: ["LevelPlayMediationBidinfluenceAdapter"],
            path: "Tests/LevelPlayMediationBidinfluenceAdapterTests"
        )
    ],
    swiftLanguageModes: [.v5]
)
