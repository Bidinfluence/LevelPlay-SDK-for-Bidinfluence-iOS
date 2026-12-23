# Changelog

## 1.0.0

First Bidinfluence LevelPlay adapter release. Adapter **1.0.0** targets `bidinfluence-sdk-ios` / CocoaPods `bidinfluenceSdk` **1.0.0** and IronSourceSDK **9.3.0.0**. iOS **14.0+**. The core SDK is not vendored in this repository.

- Rebrand packages, CocoaPods / SwiftPM coordinates, and public adapter classes to Bidinfluence.
- Depend on the published core SDK (`bidinfluenceSdk` 1.0.0).
- Compile against IronSourceSDK 9.3.0.0 adapter APIs (`adDidLoad(with:)`, `onInitDidFailWithErrorCode`, `ISAdapterErrors`).
- Forward LevelPlay `setConsent` and `setMetaData` into the IAB `UserDefaults` keys the core SDK reads before init and load.
- Map HTTP 204 / `ErrorCodes.noFill` (-9) to `ISAdapterErrorType.noFill`. Missing `placementId` stays internal. A show without a ready instance is `ISAdapterErrorAdExpired`.
- Rewarded `adDidReward` is fired only from `onUserRewarded`. Interstitial show uses `showInterstitialVideoAd` with LevelPlay's view controller (`interstitial_format=image` still uses `presentImageAd`).
- `destroyAd` detaches the banner view between waterfall requests.
