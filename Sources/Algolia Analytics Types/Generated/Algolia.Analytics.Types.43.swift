public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainCatalog: Hashable, Sendable, JSON.Coded {
        public var metrics: [Algolia.Analytics.CatalogEntry]
        public var filters: [Algolia.Analytics.CatalogEntry]
        public var groups: [Algolia.Analytics.CatalogEntry]
        public var distributions: [Algolia.Analytics.CatalogEntry]

        public init(metrics: [Algolia.Analytics.CatalogEntry], filters: [Algolia.Analytics.CatalogEntry], groups: [Algolia.Analytics.CatalogEntry], distributions: [Algolia.Analytics.CatalogEntry]) {
            self.metrics = metrics
            self.filters = filters
            self.groups = groups
            self.distributions = distributions
        }
    }
}
