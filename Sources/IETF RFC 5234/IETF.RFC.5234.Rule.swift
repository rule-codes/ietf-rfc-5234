extension IETF.RFC.`5234` {

    @frozen public struct Rule: Hashable, Sendable, Codable {

        public let name: String

        public let element: Element

        public init(
            name: String,
            element: Element
        ) {
            self.name = name
            self.element = element
        }
    }
}
