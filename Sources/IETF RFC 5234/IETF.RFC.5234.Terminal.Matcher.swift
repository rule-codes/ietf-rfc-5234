import Byte

extension IETF.RFC.`5234`.Terminal {
    @usableFromInline enum Matcher: Hashable, Sendable {
        case string(String, caseSensitive: Bool)
        case byteValue(Byte)
        case byteRange(Byte, Byte)
    }
}
