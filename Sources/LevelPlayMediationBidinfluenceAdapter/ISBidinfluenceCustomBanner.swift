#if canImport(IronSource)
import Foundation
import UIKit
import IronSource
import bidinfluenceSdk

@objc(ISBidinfluenceCustomBanner)
public final class ISBidinfluenceCustomBanner: ISBaseBanner {
    private var bannerView: UIView?
    private var loadCallback: BidinfluenceBannerLoadCallback?

    public override func loadAd(with adData: ISAdData, viewController: UIViewController, size: ISBannerSize, delegate: ISBannerAdDelegate) {
        _ = viewController
        _ = size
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

        destroyCurrentBanner()
        let callback = BidinfluenceBannerLoadCallback()
        callback.delegate = delegate
        loadCallback = callback
        let view = BidinfluenceSDK.getImageAdView(placementId, callback)
        bannerView = view
        callback.attach(view: view)
    }

    public override func destroyAd(with adData: ISAdData) {
        _ = adData
        destroyCurrentBanner()
    }

    private func destroyCurrentBanner() {
        if let banner = bannerView as? BannerAdView {
            banner.detachFromScreen()
        }
        BidinfluenceLevelPlayBannerLifetime.destroy(bannerView)
        loadCallback?.delegate = nil
        loadCallback = nil
        bannerView = nil
    }
}
#endif
