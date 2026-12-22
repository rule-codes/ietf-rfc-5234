import ASCII

extension IETF.RFC.`5234` {

    @frozen public struct Terminal: Hashable, Sendable, Codable {
        @usableFromInline let matcher: Matcher
    }
}

extension IETF.RFC.`5234`.Terminal {

    public static func string(_ string: String) -> Self {
        Self(matcher: .string(string, caseSensitive: false))
    }

    @_spi(RFC_7405)
    public static func caseSensitiveString(_ string: String) -> Self {
        Self(matcher: .string(string, caseSensitive: true))
    }

    public static func byte(_ byte: UInt8) -> Self {
        Self(matcher: .byteValue(byte))
    }

    public static func byteRange(_ lower: UInt8, _ upper: UInt8) -> Self {
        Self(matcher: .byteRange(lower, upper))
    }

    public func matches(_ bytes: [UInt8]) -> Bool {
        matches(ArraySlice(bytes))
    }

    func matches(_ bytes: ArraySlice<UInt8>) -> Bool {
        switch matcher {
        case .string(let string, let caseSensitive):
            let expected = string.utf8
            guard bytes.count == expected.count else { return false }
            guard !caseSensitive else {
                return bytes.elementsEqual(expected)
            }
            return zip(bytes, expected).allSatisfy { byte, expected in
                Self.lowercased(byte) == Self.lowercased(expected)
            }

        case .byteValue(let value):
            return bytes.count == 1 && bytes.first == value

        case .byteRange(let lower, let upper):
            guard bytes.count == 1, let byte = bytes.first else { return false }
            return byte >= lower && byte <= upper
        }
    }

    private static func lowercased(_ byte: UInt8) -> UInt8 {
        ASCII.Classification.isUppercase(byte) ? byte &+ ASCII.Case.Conversion.offset : byte
    }
}
