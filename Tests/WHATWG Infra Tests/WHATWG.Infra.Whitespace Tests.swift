import Testing
import WHATWG_Infra

@Suite
struct `WHATWG.Infra.Whitespace Tests` {
    @Test
    func `is tab, line feed, form feed, carriage return and space alone`() {
        let units = (UInt8.min...UInt8.max).filter(WHATWG.Infra.Whitespace.contains)
        #expect(units == [0x09, 0x0A, 0x0C, 0x0D, 0x20])
    }

    @Test(arguments: [
        ("\t\n\u{0C}\r a b \r\u{0C}\n\t", "a b"),
        ("a", "a"),
        ("\u{0B}a\u{A0}", "\u{0B}a\u{A0}"),
        (" \t ", ""),
        ("", ""),
    ])
    func `is stripped at both ends and kept inside`(text: String, stripped: String) {
        #expect(Array(WHATWG.Infra.Whitespace.stripped(text.utf8)) == Array(stripped.utf8))
    }
}
