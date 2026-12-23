import XCTest
@testable import LevelPlayMediationBidinfluenceAdapter

final class LevelPlayAdapterContractTests: XCTestCase {
    func testLevelPlayClassNamesMatchNSClassFromStringContract() {
        let names = [
            LevelPlayMediationBidinfluenceAdapterManifest.adapterClassName,
            LevelPlayMediationBidinfluenceAdapterManifest.bannerClassName,
            LevelPlayMediationBidinfluenceAdapterManifest.interstitialClassName,
            LevelPlayMediationBidinfluenceAdapterManifest.rewardedClassName
        ]
        XCTAssertEqual(names, [
            "ISBidinfluenceCustomAdapter",
            "ISBidinfluenceCustomBanner",
            "ISBidinfluenceCustomInterstitial",
            "ISBidinfluenceCustomRewardedVideo"
        ])
        #if canImport(IronSource)
        for name in names {
            XCTAssertNotNil(NSClassFromString(name), "LevelPlay cannot resolve \(name)")
        }
        #endif
    }

    func testPlacementIdAndUserIdParsing() {
        let configuration = ["placementId": "  place-1  ", "user_id": " user-9 "]
        XCTAssertEqual(
            BidinfluenceLevelPlayPlacementParsing.placementId(configuration: configuration, topLevel: [:]),
            "place-1"
        )
        XCTAssertEqual(
            BidinfluenceLevelPlayPlacementParsing.userId(configuration: configuration, topLevel: [:]),
            "user-9"
        )
        XCTAssertNil(BidinfluenceLevelPlayPlacementParsing.placementId(configuration: [:], topLevel: ["placementId": "   "]))
        XCTAssertTrue(BidinfluenceLevelPlayPlacementParsing.wantsImageInterstitial(
            configuration: ["interstitial_format": "image"],
            topLevel: [:]
        ))
        XCTAssertFalse(BidinfluenceLevelPlayPlacementParsing.wantsImageInterstitial(configuration: [:], topLevel: [:]))
    }

    func testNoFillAndInternalErrorMapping() {
        XCTAssertEqual(
            BidinfluenceLevelPlayFailureKind.fromSDK(errorCode: -9, errorMessage: "empty"),
            .noFill
        )
        XCTAssertEqual(
            BidinfluenceLevelPlayFailureKind.fromSDK(errorCode: -2, errorMessage: "HTTP 204"),
            .noFill
        )
        XCTAssertEqual(
            BidinfluenceLevelPlayFailureKind.fromSDK(errorCode: -2, errorMessage: "No ad fill"),
            .noFill
        )
        XCTAssertEqual(
            BidinfluenceLevelPlayFailureKind.fromSDK(errorCode: -1, errorMessage: "Failed to build request URL"),
            .internalError
        )
    }

    func testConsentAndMetadataWriteIABKeys() {
        let defaults = UserDefaults(suiteName: "LevelPlayAdapterContractTests")!
        defaults.removePersistentDomain(forName: "LevelPlayAdapterContractTests")

        BidinfluenceLevelPlayConsent.applyAdsConsent(true, defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidinfluenceLevelPlayConsent.purposeConsentsKey), "1")

        BidinfluenceLevelPlayConsent.applyAdsConsent(false, defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidinfluenceLevelPlayConsent.purposeConsentsKey), "0")

        BidinfluenceLevelPlayConsent.applyMetaData(key: "us_privacy", values: ["1YNN"], defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidinfluenceLevelPlayConsent.usPrivacyKey), "1YNN")

        BidinfluenceLevelPlayConsent.applyMetaData(key: "is_child_directed", values: ["true"], defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidinfluenceLevelPlayConsent.coppaStatusKey), "1")

        BidinfluenceLevelPlayConsent.applyMetaData(key: "coppa", values: ["0"], defaults: defaults)
        XCTAssertEqual(defaults.string(forKey: BidinfluenceLevelPlayConsent.coppaStatusKey), "0")
    }

    func testDestroyAdDetachesBannerView() {
        let parent = UIView()
        let banner = UIView()
        parent.addSubview(banner)
        XCTAssertNotNil(banner.superview)
        BidinfluenceLevelPlayBannerLifetime.destroy(banner)
        XCTAssertNil(banner.superview)
    }

    func testVersionPins() {
        XCTAssertEqual(LevelPlayMediationBidinfluenceAdapterManifest.adapterVersion, "1.0.0")
        XCTAssertEqual(LevelPlayMediationBidinfluenceAdapterManifest.coreSDKVersion, "1.0.0")
        XCTAssertEqual(LevelPlayMediationBidinfluenceAdapterManifest.minimumIronSourceCocoaPodsVersion, "9.3.0.0")
        XCTAssertEqual(LevelPlayMediationBidinfluenceAdapterManifest.minimumIOSVersion, "14.0")
    }
}
