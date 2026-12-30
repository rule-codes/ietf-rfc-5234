import Byte
import Testing
@testable import IETF_RFC_5234

enum `IETF.RFC.5234.Terminal Tests` {}

extension `IETF.RFC.5234.Terminal Tests` {
    @Suite
    struct Test {
        @Test
        func `string matching ignores ASCII case`() {
            #expect(IETF.RFC.`5234`.Terminal.string("abc").matches([Byte](bitPatterns: [0x41, 0x42, 0x43])))
        }

        @Test
        func `string matching does not trap on octets of 0x80 or more`() {
            let terminal = IETF.RFC.`5234`.Terminal.string("abc")
            #expect(!terminal.matches([Byte](bitPatterns: [0x61, 0x62, 0x80])))
            #expect(!terminal.matches([Byte](bitPatterns: [0xFF, 0x62, 0x63])))
            #expect(IETF.RFC.`5234`.Terminal.string("é").matches([Byte](utf8: "é")))
            #expect(!IETF.RFC.`5234`.Terminal.string("é").matches([Byte](bitPatterns: [0xC3, 0xA8])))
        }

        @Test
        func `a string matches only octets of its own length`() {
            let terminal = IETF.RFC.`5234`.Terminal.string("abc")
            #expect(!terminal.matches([]))
            #expect(!terminal.matches([Byte](utf8: "ab")))
            #expect(!terminal.matches([Byte](utf8: "abcd")))
        }

        @Test
        func `a byte range matches exactly one octet`() {
            let terminal = IETF.RFC.`5234`.Terminal.byteRange(Byte(bitPattern: 0x30), Byte(bitPattern: 0x39))
            #expect(terminal.matches([Byte](bitPatterns: [0x30])))
            #expect(!terminal.matches([]))
            #expect(!terminal.matches([Byte](bitPatterns: [0x30, 0x31])))
        }
    }
}
