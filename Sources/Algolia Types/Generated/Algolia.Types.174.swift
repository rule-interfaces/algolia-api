import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectedItemExternalProvider: Hashable, Sendable, JSON.Coded {
        public var index: String
        @Named("configurationID")
        public var configurationId: String
        @Named("configurationParams")
        public var configurationParams: JSON?
        public var ordering: Algolia.InjectedItemExternalProvider.Ordering?
        public var params: Algolia.BaseInjectionQueryParameters?

        @inline(never)
        public init(
            index: String,
            configurationId: String,
            configurationParams: JSON? = nil,
            ordering: Algolia.InjectedItemExternalProvider.Ordering? = nil,
            params: Algolia.BaseInjectionQueryParameters? = nil
        ) {
            self.index = index
            self.configurationId = configurationId
            self.configurationParams = configurationParams
            self.ordering = ordering
            self.params = params
        }
    }
}

extension Algolia.InjectedItemExternalProvider.Ordering {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "algoliaDefined": .algoliaDefined
            case "providerDefined": .providerDefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .algoliaDefined: "algoliaDefined"
        case .providerDefined: "providerDefined"
        case .other(let value): value
        }
    }
}

extension Algolia.InjectedItemExternalProvider {
    public enum Ordering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case algoliaDefined
        case providerDefined
        case other(String)
    }
}
