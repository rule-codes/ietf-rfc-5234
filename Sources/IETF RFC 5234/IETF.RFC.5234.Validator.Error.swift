extension IETF.RFC.`5234`.Validator {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case doesNotMatch(String)
        case incompleteMatch(String, consumed: Int, total: Int)
        case unsupportedFeature(String)
    }
}

extension IETF.RFC.`5234`.Validator.Error: CustomStringConvertible {
    public var description: String {
        var text = ""
        switch self {
        case .doesNotMatch(let ruleName):
            text.reserveCapacity(32 + ruleName.utf8.count)
            text.append("Input does not match rule '")
            text.append(ruleName)
            text.append("'")

        case .incompleteMatch(let ruleName, let consumed, let total):
            text.reserveCapacity(96 + ruleName.utf8.count)
            text.append("Incomplete match for rule '")
            text.append(ruleName)
            text.append("': consumed ")
            text.append(String(consumed))
            text.append(" of ")
            text.append(String(total))
            text.append(" bytes")

        case .unsupportedFeature(let feature):
            text.reserveCapacity(24 + feature.utf8.count)
            text.append("Unsupported feature: ")
            text.append(feature)
        }
        return text
    }
}

extension IETF.RFC.`5234`.Validator.Error: Swift.Hashable {}
