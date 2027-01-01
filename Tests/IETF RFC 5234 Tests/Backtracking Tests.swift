import Byte
import IETF_RFC_5234
import Standard_Library_Extensions_Test_Support
import Testing

enum `Backtracking Tests` {}

extension `Backtracking Tests` {
    @Suite
    struct `RFC 5234 §3.1 §3.2 §3.5 §3.6 any way of matching is accepted` {
        @Test
        func `a repetition gives back what a following element needs`() throws {
            let rule = IETF.RFC.`5234`.Rule(
                name: "number",
                element: .sequence([
                    .repetition(.ruleReference("DIGIT"), min: 1, max: nil),
                    .ruleReference("DIGIT"),
                ])
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "123"), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "12"), against: rule)
            #expect(throws: IETF.RFC.`5234`.Validator.Error.self) {
                try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "1"), against: rule)
            }
        }

        @Test
        func `a later alternative is tried when an earlier one leaves the rest unmatched`() throws {
            let rule = IETF.RFC.`5234`.Rule(
                name: "test",
                element: .sequence([
                    .alternation([.terminal(.string("a")), .terminal(.string("ab"))]),
                    .terminal(.string("c")),
                ])
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "abc"), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "ac"), against: rule)
        }

        @Test
        func `a bounded repetition gives back what a following element needs`() throws {
            let rule = IETF.RFC.`5234`.Rule(
                name: "test",
                element: .sequence([
                    .repetition(.terminal(.string("a")), min: 2, max: 3),
                    .terminal(.string("a")),
                ])
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "aaa"), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "aaaa"), against: rule)
            #expect(throws: IETF.RFC.`5234`.Validator.Error.self) {
                try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "aa"), against: rule)
            }
            #expect(throws: IETF.RFC.`5234`.Validator.Error.self) {
                try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "aaaaa"), against: rule)
            }
        }

        @Test
        func `an optional element is skipped when matching it leaves the rest unmatched`() throws {
            let rule = IETF.RFC.`5234`.Rule(
                name: "test",
                element: .sequence([
                    .optional(.terminal(.string("a"))),
                    .terminal(.string("a")),
                ])
            )

            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "a"), against: rule)
            try IETF.RFC.`5234`.Validator.validate([Byte](utf8: "aa"), against: rule)
        }

        @Test(.hang)
        func `nested unbounded repetitions finish quickly`() throws {
            let nested = IETF.RFC.`5234`.Element.repetition(
                .repetition(.terminal(.string("a")), min: 0, max: nil),
                min: 0,
                max: nil
            )
            let input = [Byte](repeating: ASCII.Code.a.byte, count: 30) + [Byte](bitPatterns: [0x62])

            #expect(throws: IETF.RFC.`5234`.Validator.Error.self) {
                try IETF.RFC.`5234`.Validator.validate(input, against: IETF.RFC.`5234`.Rule(name: "test", element: nested))
            }
            try IETF.RFC.`5234`.Validator.validate(
                input,
                against: IETF.RFC.`5234`.Rule(name: "test", element: .sequence([nested, .terminal(.string("b"))]))
            )
            #expect(throws: IETF.RFC.`5234`.Validator.Error.self) {
                try IETF.RFC.`5234`.Validator.validate(
                    input,
                    against: IETF.RFC.`5234`.Rule(
                        name: "test",
                        element: .sequence([nested, .terminal(.string("a")), .terminal(.string("c"))])
                    )
                )
            }
        }
    }
}
