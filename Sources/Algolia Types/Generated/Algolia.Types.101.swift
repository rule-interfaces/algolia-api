import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Value: Hashable, Sendable, JSON.Coded {
        public var order: [String]?
        @Named("sortRemainingBy")
        public var sortRemainingBy: Algolia.Value.SortRemainingBy?
        public var hide: [String]?

        public init(order: [String]? = nil, sortRemainingBy: Algolia.Value.SortRemainingBy? = nil, hide: [String]? = nil) {
            self.order = order
            self.sortRemainingBy = sortRemainingBy
            self.hide = hide
        }
    }
}

extension Algolia.Value.SortRemainingBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "alpha": .alpha
            case "hidden": .hidden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .alpha: "alpha"
        case .hidden: "hidden"
        case .other(let value): value
        }
    }
}

extension Algolia.Value {
    public enum SortRemainingBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case alpha
        case hidden
        case other(String)
    }
}
