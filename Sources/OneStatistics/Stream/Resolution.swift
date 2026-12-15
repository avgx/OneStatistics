import Foundation

/// Video stream resolution.
public struct Resolution: Codable, Equatable, Hashable, Sendable {
    public let width: Int
    public let height: Int

    public static let qcifNtsc = Resolution(width: 176, height: 120)
    public static let qcifPal = Resolution(width: 176, height: 144)
    public static let cifNtsc = Resolution(width: 352, height: 240)
    public static let cifPal = Resolution(width: 352, height: 288)
    public static let fourCifNtsc = Resolution(width: 704, height: 480)
    public static let fourCifPal = Resolution(width: 704, height: 576)
    public static let d1Ntsc = Resolution(width: 720, height: 480)
    public static let d1Pal = Resolution(width: 720, height: 576)
    public static let hd = Resolution(width: 1280, height: 720)
    public static let fullHd = Resolution(width: 1920, height: 1080)
    public static let qhd = Resolution(width: 2560, height: 1440)
    public static let uhd = Resolution(width: 3840, height: 2160)
    public static let uhd8k = Resolution(width: 7680, height: 4320)
    /// Dual-lens camera: two 720p frames stacked vertically.
    public static let dualHd = Resolution(width: 1280, height: 1440)
    /// Dual-lens camera: two 1080p frames stacked vertically.
    public static let dualFullHd = Resolution(width: 1920, height: 2160)
    /// Dual-lens camera: two 4K frames stacked vertically.
    public static let dualUhd = Resolution(width: 3840, height: 4320)

    public init(width: Int, height: Int) {
        precondition(width >= 0)
        precondition(height >= 0)

        self.width = width
        self.height = height
    }

    /// Raw pixel aspect ratio without rounding.
    public var aspect: Double {
        height > 0 ? Double(width) / Double(height) : 1.0
    }

    /// Display aspect ratio for this resolution.
    ///
    /// Broadcast SD formats use non-square pixels, so pixel dimensions alone
    /// do not map to standard ratios via ``AspectRatio/init(ratio:)``.
    public var naturalAspectRatio: AspectRatio {
        switch self {
        case .qcifNtsc, .qcifPal,
             .cifNtsc, .cifPal,
             .fourCifNtsc, .fourCifPal,
             .d1Ntsc, .d1Pal:
            return ._4x3
        case .hd, .fullHd, .qhd, .uhd, .uhd8k:
            return ._16x9
        case .dualHd, .dualFullHd, .dualUhd:
            return ._16x18
        default:
            return AspectRatio(ratio: aspect)
        }
    }
}

extension Resolution: Comparable {
    public static func < (lhs: Resolution, rhs: Resolution) -> Bool {
        lhs.width * lhs.height < rhs.width * rhs.height
    }
}

extension Resolution: CustomStringConvertible {
    public var description: String {
        switch self {
        case .qcifNtsc: return "QCIF NTSC (176x120)"
        case .qcifPal: return "QCIF PAL (176x144)"
        case .cifNtsc: return "CIF NTSC (352x240)"
        case .cifPal: return "CIF PAL (352x288)"
        case .fourCifNtsc: return "4CIF NTSC (704x480)"
        case .fourCifPal: return "4CIF PAL (704x576)"
        case .d1Ntsc: return "D1 NTSC (720x480)"
        case .d1Pal: return "D1 PAL (720x576)"
        case .hd: return "HD (1280x720)"
        case .fullHd: return "Full HD (1920x1080)"
        case .qhd: return "QHD/2K (2560x1440)"
        case .uhd: return "UHD/4K (3840x2160)"
        case .uhd8k: return "UHD/8K (7680x4320)"
        case .dualHd: return "Dual HD (1280x1440)"
        case .dualFullHd: return "Dual Full HD (1920x2160)"
        case .dualUhd: return "Dual UHD/4K (3840x4320)"
        default: return "\(width)x\(height)"
        }
    }
}
