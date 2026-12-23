# LevelPlay mediation — iOS

Adapter 1.0.0. Core SDK is `bidinfluence-sdk-ios` 1.0.0 (`import bidinfluenceSdk`), not a copy in this repo. IronSourceSDK 9.3.0.0. iOS 14.0+.

```text
LevelPlay
    ↓
ISBidinfluenceCustom*  (CocoaPods, canImport(IronSource))
    ↓
bidinfluenceSdk 1.0.0
```

| Role | Class |
|------|-------|
| Base | `ISBidinfluenceCustomAdapter` |
| Banner | `ISBidinfluenceCustomBanner` |
| Interstitial | `ISBidinfluenceCustomInterstitial` |
| Rewarded | `ISBidinfluenceCustomRewardedVideo` |

Instance key: `placementId`. Optional `interstitial_format=image`.

`setConsent` / `setMetaDataWithKey` write `IABTCF_PurposeConsents`, `IABUSPrivacy_String`, and `IABCOPPA_Status` before init and load.

Banner: one `getImageAdView` on load, `destroyAd` removes the view. Fullscreen load does not request a creative. Show uses the LevelPlay view controller: `showInterstitialVideoAd` or `showRewardedVideoAd`. Reward only from `onUserRewarded`.

HTTP 204 / error code `-9` maps to `ISAdapterErrorType.noFill`. A show without a ready instance uses `ISAdapterErrorAdExpired`.
