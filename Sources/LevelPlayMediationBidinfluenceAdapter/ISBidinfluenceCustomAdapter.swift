#if canImport(IronSource)
import Foundation
import IronSource
import bidinfluenceSdk

@objc(ISBidinfluenceCustomAdapter)
public final class ISBidinfluenceCustomAdapter: ISBaseNetworkAdapter {
    /// Applied only when this adapter is the one that calls `BidinfluenceSDK.initialize`.
    private static var pendingUserId: String?

    /// Publisher user id sent as `user_id` when this adapter initializes the SDK.
    /// Ignored once `BidinfluenceSDK` is already initialized. bidinfluence-sdk-ios 1.0.0 bakes `userId` at init.
    @objc public static func setUserId(_ userId: String?) {
        if BidinfluenceSDK.isInitialized() {
            NSLog("BidinfluenceLevelPlay: setUserId ignored; BidinfluenceSDK is already initialized.")
            return
        }
        pendingUserId = BidinfluenceLevelPlayPlacementParsing.normalized(userId)
    }

    public override func setConsent(_ consent: Bool) {
        BidinfluenceLevelPlayConsent.applyAdsConsent(consent)
    }

    /// LevelPlay calls this selector when the adapter responds to it. `ISBaseNetworkAdapter` does not declare the metadata protocol, so this is not an `override`.
    @objc(setMetaDataWithKey:andValues:)
    public func setMetaDataWithKey(_ key: String, andValues values: NSMutableArray) {
        let strings = values.compactMap { $0 as? String }
        BidinfluenceLevelPlayConsent.applyMetaData(key: key, values: strings)
    }

    public override func `init`(_ adData: ISAdData, delegate: ISNetworkInitializationDelegate) {
        let params = BidinfluenceLevelPlayServerParams.from(adData)
        if !BidinfluenceSDK.isInitialized() {
            let userId = params.userId ?? ISBidinfluenceCustomAdapter.pendingUserId
            NSLog("BidinfluenceLevelPlay: initializing BidinfluenceSDK \(Constants.sdkVersion) from adapter config.")
            let config = SDKConfig.Builder()
                .enableLogging(false)
                .enableDebugMode(false)
                .defaultAdPosition(.fullScreen)
                .userId(userId)
                .build()
            BidinfluenceSDK.initialize(config: config)
        } else {
            NSLog("BidinfluenceLevelPlay: BidinfluenceSDK already initialized; LevelPlay will not override configuration.")
        }
        let succeed = BidinfluenceSDK.isInitialized()
        DispatchQueue.main.async {
            if succeed {
                delegate.onInitDidSucceed()
            } else {
                delegate.onInitDidFailWithErrorCode(
                    BidinfluenceLevelPlayAdapterErrorCode.internal,
                    errorMessage: "BidinfluenceSDK initialization failed"
                )
            }
        }
    }

    public override func networkSDKVersion() -> String {
        Constants.sdkVersion
    }

    public override func adapterVersion() -> String {
        LevelPlayMediationBidinfluenceAdapterManifest.adapterVersion
    }
}
#endif
