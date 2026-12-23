extension WHATWG.Infra {
    // SOURCE: Infra Standard, "ASCII whitespace"
    @frozen public enum Whitespace {}
}

extension WHATWG.Infra.Whitespace {
    @inlinable
    public static func contains(_ unit: UInt8) -> Bool {
        unit == 0x09 || unit == 0x0A || unit == 0x0C || unit == 0x0D || unit == 0x20
    }

    // SOURCE: Infra Standard, "strip leading and trailing ASCII whitespace"
    @inlinable
    public static func stripped<Text: Swift.BidirectionalCollection<UInt8>>(_ text: Text) -> Text.SubSequence {
        var rest = text[...]
        while let first = rest.first, contains(first) { rest = rest.dropFirst() }
        while let last = rest.last, contains(last) { rest = rest.dropLast() }
        return rest
    }
}
