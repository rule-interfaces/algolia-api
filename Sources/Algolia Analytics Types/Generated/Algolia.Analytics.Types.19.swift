public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderDefinition: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var direction: Algolia.Analytics.OrderDefinition.Direction
        public var domain: String?

        public init(kind: String, direction: Algolia.Analytics.OrderDefinition.Direction, domain: String? = nil) {
            self.kind = kind
            self.direction = direction
            self.domain = domain
        }
    }
}

extension Algolia.Analytics.OrderDefinition.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Algolia.Analytics.OrderDefinition {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
