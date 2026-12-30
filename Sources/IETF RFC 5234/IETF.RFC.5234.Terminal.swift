import ASCII
public import Byte

extension IETF.RFC.`5234` {

    @frozen public struct Terminal: Hashable, Sendable {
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

    public static func byte(_ byte: Byte) -> Self {
        Self(matcher: .byteValue(byte))
    }

    public static func byteRange(_ lower: Byte, _ upper: Byte) -> Self {
        Self(matcher: .byteRange(lower, upper))
    }

    public func matches(_ bytes: [Byte]) -> Bool {
        matches(ArraySlice(bytes))
    }

    func matches(_ bytes: ArraySlice<Byte>) -> Bool {
        switch matcher {
        case .string(let string, let caseSensitive):
            let expected = string.utf8.lazy.map(Byte.init(bitPattern:))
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
            return byte.bitPattern >= lower.bitPattern && byte.bitPattern <= upper.bitPattern
        }
    }

    private static func lowercased(_ byte: Byte) -> Byte {
        ASCII.Classification.isUppercase(byte) ? ASCII.Case.Conversion.convert(ASCII.Code(unchecked: byte), to: .lower).byte : byte
    }
}
