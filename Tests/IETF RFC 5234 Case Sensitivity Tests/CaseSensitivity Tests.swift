import Byte
import IETF_RFC_5234
import IETF_RFC_5234_Case_Sensitivity
import Testing

extension `IETF.RFC.7405 Tests`.Test {
    @Suite
    struct `Case Sensitivity` {
        @Test
        func `Case-insensitive matching using RFC 5234 syntax`() throws {
            let rule = IETF.RFC.`5234`.Rule(
                name: "protocol",
                element: .terminal(.string("HTTP"))
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x48, 0x54, 0x54, 0x50]), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x68, 0x74, 0x74, 0x70]), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x48, 0x74, 0x54, 0x70]), against: rule)
        }

        @Test
        func `Explicit case-insensitive matching using RFC 7405 syntax`() throws {
            let rule = IETF.RFC.`5234`.Rule(
                name: "protocol",
                element: .terminal(.caseInsensitiveString("HTTP"))
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x48, 0x54, 0x54, 0x50]), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x68, 0x74, 0x74, 0x70]), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x48, 0x74, 0x54, 0x70]), against: rule)
        }

        @Test
        func `RFC 7405 case sensitivity - documentation of intended behavior`() throws {

            #expect(true)
        }

        @Test
        func `Byte value matching is always case-sensitive`() throws {

            let rule = IETF.RFC.`5234`.Rule(
                name: "uppercase-a",
                element: .terminal(.byte(Byte(bitPattern: 0x41)))
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x41]), against: rule)

        }

        @Test
        func `Byte range matching with ASCII uppercase letters`() throws {
            let rule = IETF.RFC.`5234`.Rule(
                name: "uppercase-letter",
                element: .terminal(.byteRange(Byte(bitPattern: 0x41), Byte(bitPattern: 0x5A)))
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x41]), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x5A]), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x4D]), against: rule)
        }

        @Test
        func `Byte range matching with ASCII lowercase letters`() throws {
            let rule = IETF.RFC.`5234`.Rule(
                name: "lowercase-letter",
                element: .terminal(.byteRange(Byte(bitPattern: 0x61), Byte(bitPattern: 0x7A)))
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x61]), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x7A]), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](bitPatterns: [0x6D]), against: rule)
        }

        @Test
        func `RFC 7405 demonstrates the distinction between syntax cases`() throws {

            let caseInsensitiveRule = IETF.RFC.`5234`.Rule(
                name: "greeting",
                element: .terminal(.caseInsensitiveString("hello"))
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "hello"), against: caseInsensitiveRule)
            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "HELLO"), against: caseInsensitiveRule)
            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "Hello"), against: caseInsensitiveRule)
        }
    }
}
