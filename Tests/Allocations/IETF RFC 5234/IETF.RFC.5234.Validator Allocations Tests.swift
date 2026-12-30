import Byte
#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_5234
    import Testing

    extension Allocations {
        static let word = IETF.RFC.`5234`.Rule(
            name: "word",
            element: .repetition(.ruleReference("ALPHA"), min: 1, max: nil)
        )

        static let greeting = IETF.RFC.`5234`.Rule(
            name: "greeting",
            element: .sequence([.ruleReference("word"), .terminal(.byte(Byte(bitPattern: 0x21)))])
        )

        static let letters = [Byte](utf8: "abc")

        static let shout = [Byte](utf8: "hi!")

        @Test
        func `Validator.validate(_:against:) keeps its working sets`() {
            Self.record("IETF.RFC.`5234`.Validator.validate(_:against:)", expected: 16) {
                do { Benchmark.consume(try IETF.RFC.`5234`.Validator.validate(Self.letters, against: Self.word)) } catch {}
            }
        }

        @Test
        func `Validator.validate(_:against:in:) keeps its working sets`() {
            Self.record("IETF.RFC.`5234`.Validator.validate(_:against:in:)", expected: 18) {
                do {
                    Benchmark.consume(try IETF.RFC.`5234`.Validator.validate(Self.shout, against: Self.greeting, in: [Self.word]))
                } catch {}
            }
        }
    }
#endif
