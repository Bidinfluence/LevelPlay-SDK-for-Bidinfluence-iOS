Pod::Spec.new do |spec|
  spec.name         = "LevelPlayMediationBidinfluenceAdapter"
  spec.version      = "1.0.0"
  spec.summary      = "Bidinfluence LevelPlay custom adapter for iOS"
  spec.description  = <<-DESC
                      LevelPlay custom network adapter for Bidinfluence on iOS.
                      Depends on bidinfluenceSdk 1.0.0 and IronSourceSDK 9.3.0.0. iOS 14.0+.
                      Apple TV is not a LevelPlay target: IronSourceSDK publishes an iOS slice only.
                      DESC

  spec.homepage     = "https://github.com/Bidinfluence/LevelPlay-SDK-for-Bidinfluence-iOS"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author       = { "Bidinfluence" => "dev@bidinfluence.com" }

  spec.platform     = :ios, "14.0"
  spec.ios.deployment_target = "14.0"
  spec.swift_versions = ["5.9"]

  spec.source       = { :git => "https://github.com/Bidinfluence/LevelPlay-SDK-for-Bidinfluence-iOS.git", :tag => "v#{spec.version}" }

  spec.source_files = "Sources/LevelPlayMediationBidinfluenceAdapter/**/*.swift"
  spec.resource_bundles = {
    "LevelPlayMediationBidinfluenceAdapter_Privacy" => "Sources/LevelPlayMediationBidinfluenceAdapter/PrivacyInfo.xcprivacy"
  }

  spec.dependency "bidinfluenceSdk", "1.0.0"
  spec.dependency "IronSourceSDK", "9.3.0.0"
end
