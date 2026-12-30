public import Byte

extension IETF.RFC.`5234` {

    public enum Validator {}
}

extension IETF.RFC.`5234`.Validator {

    public static func validate(
        _ bytes: [Byte],
        against rule: IETF.RFC.`5234`.Rule
    ) throws(Error) {
        try validate(bytes, against: rule, in: [])
    }

    public static func validate(
        _ bytes: [Byte],
        against rule: IETF.RFC.`5234`.Rule,
        in grammar: [IETF.RFC.`5234`.Rule]
    ) throws(Error) {
        var rules: [String: IETF.RFC.`5234`.Rule] = [:]
        rules.reserveCapacity(grammar.count + 1)
        for defined in grammar {
            rules[defined.name.lowercased()] = defined
        }
        rules[rule.name.lowercased()] = rule
        var matcher = Matcher(
            bytes: bytes,
            rules: rules,
            memo: [Expansion(name: rule.name.lowercased(), offset: 0): nil]
        )
        let ends = try matcher.ends(of: rule.element, from: 0)
        guard let consumed = ends.max() else {
            throw Error.doesNotMatch(rule.name)
        }
        guard consumed == bytes.count else {
            throw Error.incompleteMatch(
                rule.name,
                consumed: consumed,
                total: bytes.count
            )
        }
    }
}

extension IETF.RFC.`5234`.Validator {
    fileprivate static let core: [String: IETF.RFC.`5234`.Rule] = IETF.RFC.`5234`.CoreRules.all.values.reduce(into: [:]) { rules, rule in
        rules[rule.name.lowercased()] = rule
    }

    fileprivate struct Expansion: Hashable {
        let name: String
        let offset: Int
    }

    fileprivate struct Matcher {
        let bytes: [Byte]
        let rules: [String: IETF.RFC.`5234`.Rule]
        var memo: [Expansion: Set<Int>?]
    }
}

extension IETF.RFC.`5234`.Validator.Matcher {
    mutating func ends(
        of element: IETF.RFC.`5234`.Element,
        from offset: Int
    ) throws(IETF.RFC.`5234`.Validator.Error) -> Set<Int> {
        switch element {
        case .terminal(let terminal):
            let rest = bytes.dropFirst(offset)
            let text =
                switch terminal.matcher {
                case .string(let string, _): rest.prefix(string.utf8.count)
                case .byteValue, .byteRange: rest.prefix(1)
                }
            return terminal.matches(text) ? [text.endIndex] : []

        case .sequence(let elements):
            var positions: Set<Int> = [offset]
            for element in elements {
                var next: Set<Int> = []
                for position in positions {
                    next.formUnion(try ends(of: element, from: position))
                }
                guard !next.isEmpty else { return [] }
                positions = next
            }
            return positions

        case .alternation(let elements):
            var positions: Set<Int> = []
            for element in elements {
                positions.formUnion(try ends(of: element, from: offset))
            }
            return positions

        case .optional(let element):
            return try ends(of: element, from: offset).union([offset])

        case .repetition(let element, let min, let max):
            if let max, max < min { return [] }
            var found: Set<Int> = min == 0 ? [offset] : []
            var frontier: Set<Int> = [offset]
            var count = 0
            while !frontier.isEmpty {
                if let max, count >= max { break }
                var next: Set<Int> = []
                for position in frontier {
                    next.formUnion(try ends(of: element, from: position))
                }
                count += 1
                if next == frontier {
                    found.formUnion(next)
                    break
                }
                if count >= min {
                    next.subtract(found)
                    found.formUnion(next)
                }
                frontier = next
            }
            return found

        case .ruleReference(let name):
            let key = name.lowercased()
            guard let referenced = rules[key] ?? IETF.RFC.`5234`.Validator.core[key] else {
                throw .unsupportedFeature("Undefined rule '\(name)'")
            }
            let expansion = IETF.RFC.`5234`.Validator.Expansion(name: key, offset: offset)
            if let known = memo[expansion] {
                guard let positions = known else {
                    throw .unsupportedFeature("Left recursion in rule '\(referenced.name)'")
                }
                return positions
            }
            memo.updateValue(nil, forKey: expansion)
            let positions = try ends(of: referenced.element, from: offset)
            memo[expansion] = positions
            return positions
        }
    }
}
