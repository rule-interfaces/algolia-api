public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectedItemExternal: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var ordering: Algolia.InjectedItemExternal.Ordering?
        public var params: Algolia.BaseInjectionQueryParameters?

        public init(index: String, ordering: Algolia.InjectedItemExternal.Ordering? = nil, params: Algolia.BaseInjectionQueryParameters? = nil) {
            self.index = index
            self.ordering = ordering
            self.params = params
        }
    }
}

extension Algolia.InjectedItemExternal.Ordering {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "algoliaDefined": .algoliaDefined
            case "default": .`default`
            case "userDefined": .userDefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .algoliaDefined: "algoliaDefined"
        case .`default`: "default"
        case .userDefined: "userDefined"
        case .other(let value): value
        }
    }
}

extension Algolia.InjectedItemExternal {
    public enum Ordering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case algoliaDefined
        case `default`
        case userDefined
        case other(String)
    }
}
