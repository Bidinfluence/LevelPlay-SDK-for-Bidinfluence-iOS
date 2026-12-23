import Foundation

/// LevelPlay load/show failure class, independent of the IronSource module so tests can run under SwiftPM.
public enum BidinfluenceLevelPlayFailureKind: Equatable {
    case noFill
    case missingParams
    case adExpired
    case internalError

    /// `Constants.ErrorCodes.noFill` in bidinfluence-sdk-ios 1.0.0.
    public static let sdkNoFillErrorCode = -9

    public static func fromSDK(errorCode: Int, errorMessage: String) -> BidinfluenceLevelPlayFailureKind {
        let message = errorMessage.lowercased()
        if errorCode == sdkNoFillErrorCode
            || message.contains("204")
            || message.contains("no fill")
            || message.contains("no ad fill") {
            return .noFill
        }
        return .internalError
    }
}
