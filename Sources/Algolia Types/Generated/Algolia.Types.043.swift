public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionSearchForFacetValuesResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Algolia.SearchForFacetValuesResults]?

        public init(results: [Algolia.SearchForFacetValuesResults]? = nil) {
            self.results = results
        }
    }
}
