public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionFacetOrdering: Hashable, Sendable, JSON.Coded {
        public var facets: Algolia.IndexSettingsFacets?
        public var values: [String: Algolia.Value]?

        public init(facets: Algolia.IndexSettingsFacets? = nil, values: [String: Algolia.Value]? = nil) {
            self.facets = facets
            self.values = values
        }
    }
}
