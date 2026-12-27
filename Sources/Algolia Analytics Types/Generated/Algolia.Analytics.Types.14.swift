public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Catalog: Hashable, Sendable, JSON.Coded {
        public var domains: [String: Algolia.Analytics.DomainCatalog]

        public init(domains: [String: Algolia.Analytics.DomainCatalog]) {
            self.domains = domains
        }
    }
}
