import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchForFacetValuesResults: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        @Named("facetHits")
        public var facetHits: [Algolia.SearchForFacetValuesResults.FacetHits]
        @Named("exhaustiveFacetsCount")
        public var exhaustiveFacetsCount: Bool
        @Named("processingTimeMS")
        public var processingTimeMs: Int64?

        public init(indexName: String, facetHits: [Algolia.SearchForFacetValuesResults.FacetHits], exhaustiveFacetsCount: Bool, processingTimeMs: Int64? = nil) {
            self.indexName = indexName
            self.facetHits = facetHits
            self.exhaustiveFacetsCount = exhaustiveFacetsCount
            self.processingTimeMs = processingTimeMs
        }
    }
}

extension Algolia.SearchForFacetValuesResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetHits: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var highlighted: String
        public var count: Int64

        public init(value: String, highlighted: String, count: Int64) {
            self.value = value
            self.highlighted = highlighted
            self.count = count
        }
    }
}
