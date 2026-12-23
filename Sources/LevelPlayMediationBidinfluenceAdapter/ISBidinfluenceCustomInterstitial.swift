#if canImport(IronSource)
import Foundation
import UIKit
import IronSource
import bidinfluenceSdk

@objc(ISBidinfluenceCustomInterstitial)
public final class ISBidinfluenceCustomInterstitial: ISBaseInterstitial {
    private var showCallback: BidinfluenceInterstitialShowCallback?
    /// Ready state is per adapter instance. Load does not request a creative.
    private var readyPlacementId: String?

    public override func loadAd(with adData: ISAdData, delegate: ISInterstitialAdDelegate) {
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

    public override func showAd(with viewController: UIViewController, adData: ISAdData, delegate: ISInterstitialAdDelegate) {
        let params = BidinfluenceLevelPlayServerParams.from(adData)
        guard let placementId = params.placementId else {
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
                    errorMessage: "Interstitial ad is not ready"
                )
            }
            return
        }

        readyPlacementId = nil
        let callback = BidinfluenceInterstitialShowCallback()
        callback.delegate = delegate
        showCallback = callback
        let present = {
            if params.imageInterstitial {
                BidinfluenceSDK.presentImageAd(placementId, from: viewController, callback: callback)
            } else {
                BidinfluenceSDK.showInterstitialVideoAd(placementId, from: viewController, callback: callback)
            }
        }
        if Thread.isMainThread {
            present()
        } else {
            DispatchQueue.main.async(execute: present)
        }
    }
}
#endif
