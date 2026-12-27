import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryCategorization: Hashable, Sendable, JSON.Coded {
        @Named("normalizedQuery")
        public var normalizedQuery: String?
        public var count: Int64?
        public var type: Algolia.QueryCategorization.TypeValue?
        public var categories: [Algolia.CategoryPrediction]?
        public var autofiltering: Algolia.AutoFilteringResult?

        public init(
            normalizedQuery: String? = nil,
            count: Int64? = nil,
            type: Algolia.QueryCategorization.TypeValue? = nil,
            categories: [Algolia.CategoryPrediction]? = nil,
            autofiltering: Algolia.AutoFilteringResult? = nil
        ) {
            self.normalizedQuery = normalizedQuery
            self.count = count
            self.type = type
            self.categories = categories
            self.autofiltering = autofiltering
        }
    }
}

extension Algolia.QueryCategorization.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "narrow": .narrow
            case "broad": .broad
            case "ambiguous": .ambiguous
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .narrow: "narrow"
        case .broad: "broad"
        case .ambiguous: "ambiguous"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Algolia.QueryCategorization {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case narrow
        case broad
        case ambiguous
        case none
        case other(String)
    }
}
