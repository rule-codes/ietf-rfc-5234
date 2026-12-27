import Testing
@testable import IETF_RFC_5234

enum `IETF.RFC.5234.Terminal Tests` {}

extension `IETF.RFC.5234.Terminal Tests` {
    @Suite
    struct Test {
        @Test
        func `string matching ignores ASCII case`() {
            #expect(IETF.RFC.`5234`.Terminal.string("abc").matches([0x41, 0x42, 0x43]))
        }

        @Test
        func `string matching does not trap on octets of 0x80 or more`() {
            let terminal = IETF.RFC.`5234`.Terminal.string("abc")
            #expect(!terminal.matches([0x61, 0x62, 0x80]))
            #expect(!terminal.matches([0xFF, 0x62, 0x63]))
            #expect(IETF.RFC.`5234`.Terminal.string("é").matches(Array("é".utf8)))
            #expect(!IETF.RFC.`5234`.Terminal.string("é").matches([0xC3, 0xA8]))
        }

        @Test
        func `a string matches only octets of its own length`() {
            let terminal = IETF.RFC.`5234`.Terminal.string("abc")
            #expect(!terminal.matches([]))
            #expect(!terminal.matches(Array("ab".utf8)))
            #expect(!terminal.matches(Array("abcd".utf8)))
        }

        @Test
        func `a byte range matches exactly one octet`() {
            let terminal = IETF.RFC.`5234`.Terminal.byteRange(0x30, 0x39)
            #expect(terminal.matches([0x30]))
            #expect(!terminal.matches([]))
            #expect(!terminal.matches([0x30, 0x31]))
        }
    }
}
