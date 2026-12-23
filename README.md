# LevelPlay adapter for Bidinfluence on iOS

Unity LevelPlay custom network adapter. This repository does not vendor the core SDK.

| Component | Version |
|-----------|---------|
| `LevelPlayMediationBidinfluenceAdapter` | 1.0.0 |
| `bidinfluence-sdk-ios` / CocoaPods `bidinfluenceSdk` | 1.0.0 |
| `IronSourceSDK` | 9.3.0.0 |
| iOS | 14.0+ |

Apple TV is not a LevelPlay target. `IronSourceSDK` publishes an iOS slice only.

## CocoaPods

```ruby
platform :ios, '14.0'
use_frameworks!

target 'YourApp' do
  pod 'IronSourceSDK', '9.3.0.0'
  pod 'LevelPlayMediationBidinfluenceAdapter', '1.0.0'
end
```

`bidinfluenceSdk` 1.0.0 is pulled in by the adapter pod. Until that pod is on CocoaPods trunk, add the GitHub source:

```ruby
pod 'bidinfluenceSdk', :git => 'https://github.com/Bidinfluence/bidinfluence-sdk-ios.git', :tag => 'v1.0.0'
```

## Swift Package Manager

```swift
.package(url: "https://github.com/Bidinfluence/LevelPlay-SDK-for-Bidinfluence-iOS.git", from: "1.0.0")
```

`ISBidinfluenceCustom*` types are compiled only when IronSource is linked (`canImport(IronSource)`). SwiftPM resolves `bidinfluenceSdk` but does not link IronSource, so production mediation still uses CocoaPods.

## Dashboard

- Base: `ISBidinfluenceCustomAdapter`
- Banner: `ISBidinfluenceCustomBanner`
- Interstitial: `ISBidinfluenceCustomInterstitial`
- Rewarded: `ISBidinfluenceCustomRewardedVideo`
- Instance parameter: `placementId`

Optional instance key `interstitial_format=image` uses `presentImageAd`. The default interstitial is `showInterstitialVideoAd` with the view controller LevelPlay passes in. Rewarded show is `showRewardedVideoAd`. `adDidReward` is sent only from `onUserRewarded`.

`ISBidinfluenceCustomAdapter.setConsent` and `setMetaDataWithKey` write the IAB UserDefaults keys the core SDK reads (`IABTCF_PurposeConsents`, `IABUSPrivacy_String`, `IABCOPPA_Status`) before init and load.

`ISBidinfluenceCustomAdapter.setUserId` is applied only when this adapter initializes the SDK (`SDKConfig.userId`). Instance keys `userId` / `user_id` override it.

See `CHANGELOG.md` and `docs/LEVELPLAY_MEDIATION.md`.

## Local checks

```bash
xcodebuild test -scheme LevelPlayMediationBidinfluenceAdapter -destination 'platform=iOS Simulator,name=iPhone 17' -skipPackagePluginValidation CODE_SIGNING_ALLOWED=NO
pod lib lint LevelPlayMediationBidinfluenceAdapter.podspec --allow-warnings
```

IronSource is not a SwiftPM dependency, so `ISBidinfluenceCustom*` compile only when `canImport(IronSource)` (CocoaPods). Unit tests cover placement parsing, no-fill mapping, consent keys, banner detach, and the `NSClassFromString` class names.

## License

MIT. See `LICENSE`.
