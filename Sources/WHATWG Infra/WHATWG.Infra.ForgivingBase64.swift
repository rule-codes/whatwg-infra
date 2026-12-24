public import Byte
import IETF_RFC_4648

extension WHATWG.Infra {
    @frozen public enum ForgivingBase64 {}
}

extension WHATWG.Infra.ForgivingBase64 {
    // SOURCE: Infra Standard, "forgiving-base64 decode"
    public static func decode(_ data: some Swift.Collection<UInt8>) -> [Byte]? {
        var units = data.filter { !WHATWG.Infra.Whitespace.contains($0) }
        if units.count.isMultiple(of: 4) {
            for _ in 0..<2 where units.last == UInt8(ascii: "=") { units.removeLast() }
        }
        guard units.count % 4 != 1, !units.contains(UInt8(ascii: "=")) else { return nil }
        return IETF.RFC.`4648`.Base64.decode(
            Swift.String(decoding: units, as: UTF8.self),
            strictness: .init(rejectWhitespace: true, rejectNonzeroTrailingBits: false),
            padding: .optional
        )
    }
}
