# Release status (LevelPlay — iOS)

**LevelPlay iOS:** adapter **1.0.0** for Banner, Interstitial, and Rewarded. Core SDK is CocoaPods `bidinfluenceSdk` **1.0.0** (not a copy in this repo). IronSourceSDK **9.3.0.0**. iOS **14.0+**.

**Integration:** CocoaPods from GitHub tags until `bidinfluenceSdk` and the adapter are on trunk. SwiftPM resolves `bidinfluenceSdk` but does not link IronSource, so `ISBidinfluenceCustom*` require `canImport(IronSource)`.

**OpenRTB 2.6:** not implemented. Endpoint override keys are ignored.

**Apple TV:** not a LevelPlay target. `IronSourceSDK` has no tvOS slice.

**Load/show:** banner loads once via `getImageAdView` and `destroyAd` detaches it. Interstitial and rewarded load only mark the instance ready. Show uses `showInterstitialVideoAd` / `showRewardedVideoAd` with LevelPlay's view controller. `interstitial_format=image` uses `presentImageAd`. Reward only from `onUserRewarded`.
