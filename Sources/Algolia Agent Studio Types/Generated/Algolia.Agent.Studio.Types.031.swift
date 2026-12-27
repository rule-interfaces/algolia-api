import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlgoliaCompareProductsToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.Name.algoliaCompareProducts)
        public let name: Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.Name
        public let type: Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.TypeValue
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
            self.name = .algoliaCompareProducts
            self.type = .algoliaCompareProducts
        }

        private init(name: Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.Name, type: Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.TypeValue, description: String?) {
            self.name = name
            self.type = type
            self.description = description
        }
    }
}

extension Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.Name {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case algoliaCompareProducts = "algolia_compare_products"
    }
}

extension Algolia.Agent.Studio.AlgoliaCompareProductsToolConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case algoliaCompareProducts = "algolia_compare_products"
    }
}
