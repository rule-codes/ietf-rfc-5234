@_spi(RFC_7405) import IETF_RFC_5234

extension IETF.RFC.`5234`.Terminal {

    public static func caseInsensitiveString(_ string: String) -> Self {

        Self.string(string)
    }
}
