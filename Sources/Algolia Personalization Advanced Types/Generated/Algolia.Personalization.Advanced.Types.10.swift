public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchFilters: Hashable, Sendable, JSON.Coded {
        public var indices: [String]?
        public var strategy: Algolia.Personalization.Advanced.SearchFilters.Strategy?
        public var filters: Algolia.Personalization.Advanced.SearchFilter?

        public init(indices: [String]? = nil, strategy: Algolia.Personalization.Advanced.SearchFilters.Strategy? = nil, filters: Algolia.Personalization.Advanced.SearchFilter? = nil) {
            self.indices = indices
            self.strategy = strategy
            self.filters = filters
        }
    }
}

extension Algolia.Personalization.Advanced.SearchFilters.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "session": .session
            case "historical": .historical
            case "hybrid": .hybrid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .session: "session"
        case .historical: "historical"
        case .hybrid: "hybrid"
        case .other(let value): value
        }
    }
}

extension Algolia.Personalization.Advanced.SearchFilters {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case session
        case historical
        case hybrid
        case other(String)
    }
}
