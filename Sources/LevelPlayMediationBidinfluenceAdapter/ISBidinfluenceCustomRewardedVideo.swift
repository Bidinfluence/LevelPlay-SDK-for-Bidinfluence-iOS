#if canImport(IronSource)
import Foundation
import UIKit
import IronSource
import bidinfluenceSdk

@objc(ISBidinfluenceCustomRewardedVideo)
public final class ISBidinfluenceCustomRewardedVideo: ISBaseRewardedVideo {
    private var showCallback: BidinfluenceRewardedShowCallback?
    /// Ready state is per adapter instance. Load does not request a creative.
    private var readyPlacementId: String?

    public override func loadAd(with adData: ISAdData, delegate: ISRewardedVideoAdDelegate) {
        guard let placementId = bidinfluencePlacementId(from: adData) else {
            DispatchQueue.main.async {
                delegate.adDidFailToLoadWith(
                    .internal,
                    errorCode: BidinfluenceLevelPlayAdapterErrorCode.missingParams,
                    errorMessage: "Missing placementId"
                )
            }
            return
        }
        guard BidinfluenceSDK.isInitialized() else {
            DispatchQueue.main.async {
                delegate.adDidFailToLoadWith(
                    .internal,
                    errorCode: BidinfluenceLevelPlayAdapterErrorCode.internal,
                    errorMessage: "BidinfluenceSDK is not initialized"
                )
            }
            return
        }

        readyPlacementId = placementId
        DispatchQueue.main.async {
            delegate.adDidLoad()
        }
    }

    public override func isAdAvailable(with adData: ISAdData) -> Bool {
        guard let placementId = bidinfluencePlacementId(from: adData) else { return false }
        return placementId == readyPlacementId
    }

    public override func showAd(with viewController: UIViewController, adData: ISAdData, delegate: ISRewardedVideoAdDelegate) {
        guard let placementId = bidinfluencePlacementId(from: adData) else {
            DispatchQueue.main.async {
                delegate.adDidFailToShowWithErrorCode(
                    BidinfluenceLevelPlayAdapterErrorCode.missingParams,
                    errorMessage: "Missing placementId"
                )
            }
            return
        }

        guard placementId == readyPlacementId else {
            DispatchQueue.main.async {
                delegate.adDidFailToShowWithErrorCode(
                    BidinfluenceLevelPlayAdapterErrorCode.adExpired,
                    errorMessage: "Rewarded ad is not ready"
                )
            }
            return
        }

        readyPlacementId = nil
        let callback = BidinfluenceRewardedShowCallback()
        callback.delegate = delegate
        showCallback = callback
        let present = {
            BidinfluenceSDK.showRewardedVideoAd(placementId, from: viewController, callback: callback)
        }
        if Thread.isMainThread {
            present()
        } else {
            DispatchQueue.main.async(execute: present)
        }
    }
}
#endif
