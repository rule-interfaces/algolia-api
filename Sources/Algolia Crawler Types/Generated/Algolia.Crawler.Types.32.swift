public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetOrdering: Hashable, Sendable, JSON.Coded {
        public var facets: Algolia.Crawler.Facets?
        public var values: [String: Algolia.Crawler.Value]?

        public init(facets: Algolia.Crawler.Facets? = nil, values: [String: Algolia.Crawler.Value]? = nil) {
            self.facets = facets
            self.values = values
        }
    }
}
