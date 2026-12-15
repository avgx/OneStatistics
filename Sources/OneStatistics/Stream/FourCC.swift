import Foundation

/// A codec identifier stored as a four-character code in `/statistics` data.
///
/// Unknown values are preserved so the model remains forward compatible with
/// codecs introduced by the server.
public struct FourCC: Codable, Equatable, Hashable, Sendable {
    public let rawValue: Int

    public init(rawValue: Int) {
        self.rawValue = rawValue
    }

    public static let h264 = FourCC(rawValue: 0x34363248)
    public static let h265 = FourCC(rawValue: 0x35363248)
    public static let mpeg4 = FourCC(rawValue: 0x3447504D)
    public static let mjpg = FourCC(rawValue: 0x47504A4D)
    public static let mp4v = FourCC(rawValue: 0x5634504D)
    public static let fmp4 = FourCC(rawValue: 0x34504D46)
    public static let avc1 = FourCC(rawValue: 0x31435641)
    public static let hev1 = FourCC(rawValue: 0x31564548)
    public static let hvc1 = FourCC(rawValue: 0x31435648)

    /// The four code bytes in the order used by the server's integer value.
    public var string: String {
        Self.string(from: rawValue)
    }

    public static func string(from rawValue: Int) -> String {
        String((0..<4).map { index in
            Character(UnicodeScalar(UInt8(truncatingIfNeeded: rawValue >> (index * 8))))
        })
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        rawValue = try container.decode(Int.self)
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}
