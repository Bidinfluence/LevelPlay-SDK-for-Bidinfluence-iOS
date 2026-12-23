import Foundation

/// Adapter identity LevelPlay resolves with `NSClassFromString`, plus the pinned core / IronSource versions.
public enum LevelPlayMediationBidinfluenceAdapterManifest {
    public static let adapterVersion = "1.0.0"
    /// Pinned `bidinfluence-sdk-ios` / CocoaPods `bidinfluenceSdk` release. Runtime `networkSDKVersion()` reads `Constants.sdkVersion`.
    public static let coreSDKVersion = "1.0.0"
    public static let minimumIronSourceCocoaPodsVersion = "9.3.0.0"
    public static let minimumIOSVersion = "14.0"
    public static let placementInstanceKey = "placementId"

    public static let adapterClassName = "ISBidinfluenceCustomAdapter"
    public static let bannerClassName = "ISBidinfluenceCustomBanner"
    public static let interstitialClassName = "ISBidinfluenceCustomInterstitial"
    public static let rewardedClassName = "ISBidinfluenceCustomRewardedVideo"

    public static let integrationNote =
        "ISBidinfluenceCustomAdapter, Banner, Interstitial, and Rewarded require CocoaPods: bidinfluenceSdk + IronSourceSDK + LevelPlayMediationBidinfluenceAdapter."
}
