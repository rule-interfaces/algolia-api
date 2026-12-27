import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionCondition: Hashable, Sendable, JSON.Coded {
        public var pattern: String?
        public var anchoring: Algolia.CompositionCondition.Anchoring?
        public var context: String?
        public var filters: String?
        @Named("sortBy")
        public var sortBy: String?

        public init(pattern: String? = nil, anchoring: Algolia.CompositionCondition.Anchoring? = nil, context: String? = nil, filters: String? = nil, sortBy: String? = nil) {
            self.pattern = pattern
            self.anchoring = anchoring
            self.context = context
            self.filters = filters
            self.sortBy = sortBy
        }
    }
}

extension Algolia.CompositionCondition.Anchoring {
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

extension Algolia.CompositionCondition {
    public enum Anchoring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case startsWith
        case endsWith
        case contains
        case other(String)
    }
}
