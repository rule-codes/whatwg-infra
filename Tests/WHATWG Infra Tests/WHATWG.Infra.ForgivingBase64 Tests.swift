import Byte
import Testing
import WHATWG_Infra

@Suite
struct `WHATWG.Infra.ForgivingBase64 Tests` {
    @Test(arguments: [
        ("", ""),
        (" \t\n\u{0C}\r", ""),
        ("WA==", "X"),
        ("WA", "X"),
        ("WGE=", "Xa"),
        ("WGE", "Xa"),
        ("WGFi", "Xab"),
        (" W\tG\nF\u{0C}i\r", "Xab"),
        ("WA= =", "X"),
        ("WB==", "X"),
        ("WGF", "Xa"),
    ])
    func `decodes with or without padding, whitespace and spare bits`(data: String, bytes: String) {
        #expect(WHATWG.Infra.ForgivingBase64.decode(data.utf8) == [Byte](utf8: bytes))
    }

    @Test
    func `decodes both characters outside the alphanumerics`() {
        #expect(WHATWG.Infra.ForgivingBase64.decode("+/+/".utf8)?.map(\.bitPattern) == [0xFB, 0xFF, 0xBF])
    }

    @Test(arguments: [
        "W", "WGFiW", "=", "==", "===", "====", "WA=", "W===", "WGFi=", "WA==WA==", "W=A=",
        "W!Fh", "-_-_", "WGF\u{E9}", "W\u{0B}GF", "WGFi\u{0B}WGF",
    ])
    func `fails on any other length or character`(data: String) {
        #expect(WHATWG.Infra.ForgivingBase64.decode(data.utf8) == nil)
    }

    @Test
    func `fails on bytes that are no text`() {
        #expect(WHATWG.Infra.ForgivingBase64.decode([0x57, 0x41, 0xFF, 0x41]) == nil)
    }
}
