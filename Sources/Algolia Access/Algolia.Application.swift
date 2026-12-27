public import IETF_RFC_9110

extension Algolia {
    @frozen public struct Application: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Algolia.Application: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Algolia.Application: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Algolia.Application {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "X-Algolia-Application-Id") }
}
