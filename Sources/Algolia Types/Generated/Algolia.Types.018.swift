import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Condition: Hashable, Sendable, JSON.Coded {
        public var pattern: String?
        public var anchoring: Algolia.Condition.Anchoring?
        public var alternatives: Bool?
        public var context: String?
        public var filters: String?
        @Named("excludeContexts")
        public var excludeContexts: [String]?

        public init(
            pattern: String? = nil,
            anchoring: Algolia.Condition.Anchoring? = nil,
            alternatives: Bool? = nil,
            context: String? = nil,
            filters: String? = nil,
            excludeContexts: [String]? = nil
        ) {
            self.pattern = pattern
            self.anchoring = anchoring
            self.alternatives = alternatives
            self.context = context
            self.filters = filters
            self.excludeContexts = excludeContexts
        }
    }
}

extension Algolia.Condition.Anchoring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "startsWith": .startsWith
            case "endsWith": .endsWith
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .startsWith: "startsWith"
        case .endsWith: "endsWith"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension Algolia.Condition {
    public enum Anchoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case startsWith
        case endsWith
        case contains
        case other(String)
    }
}
