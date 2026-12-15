import Foundation

/// Video aspect ratio.
public enum AspectRatio: Equatable, Sendable {
    case _1x1
    case _4x3
    case _16x10
    case _16x9
    /// Two 16:9 frames stacked vertically (dual-lens camera).
    case _16x18
    case _21x9
    case _32x9
    case custom(ratio: Double)

    /// Numeric value of the aspect ratio.
    public var numericValue: Double {
        switch self {
        case ._1x1: return 1.0
        case ._4x3: return 4.0 / 3.0
        case ._16x10: return 16.0 / 10.0
        case ._16x9: return 16.0 / 9.0
        case ._16x18: return 16.0 / 18.0
        case ._21x9: return 21.0 / 9.0
        case ._32x9: return 32.0 / 9.0
        case .custom(let ratio): return ratio
        }
    }

    /// All standard aspect ratios (excluding custom).
    public static var standardRatios: [AspectRatio] {
        [._1x1, ._4x3, ._16x10, ._16x9, ._16x18, ._21x9, ._32x9]
    }

    /// Indicates whether this is a custom ratio.
    public var isCustom: Bool {
        if case .custom = self {
            return true
        }
        return false
    }

    private static let tolerance = 0.02

    public init(ratio: Double) {
        precondition(ratio >= 0)

        if abs(ratio - 1.0) < Self.tolerance {
            self = ._1x1
        } else if abs(ratio - (4.0 / 3.0)) < Self.tolerance {
            self = ._4x3
        } else if abs(ratio - (16.0 / 10.0)) < Self.tolerance {
            self = ._16x10
        } else if abs(ratio - (16.0 / 9.0)) < Self.tolerance {
            self = ._16x9
        } else if abs(ratio - (16.0 / 18.0)) < Self.tolerance {
            self = ._16x18
        } else if abs(ratio - (21.0 / 9.0)) < Self.tolerance {
            self = ._21x9
        } else if abs(ratio - (32.0 / 9.0)) < Self.tolerance {
            self = ._32x9
        } else {
            self = .custom(ratio: ratio)
        }
    }
}

extension AspectRatio: CustomStringConvertible {
    public var description: String {
        switch self {
        case ._1x1: return "1:1 (Square)"
        case ._4x3: return "4:3 (Standard)"
        case ._16x10: return "16:10 (Widescreen)"
        case ._16x9: return "16:9 (HD)"
        case ._16x18: return "16:18 (Dual 16:9 stacked)"
        case ._21x9: return "21:9 (Ultra-wide)"
        case ._32x9: return "32:9 (Super ultra-wide)"
        case .custom(let ratio):
            if ratio >= 1.0 {
                return String(format: "%.2f:1", ratio)
            } else {
                return String(format: "1:%.2f", 1.0 / ratio)
            }
        }
    }
}
