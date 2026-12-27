import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchForFacetValuesResponse: Hashable, Sendable, JSON.Coded {
        @Named("facetHits")
        public var facetHits: [Algolia.SearchForFacetValuesResponse.FacetHits]
        @Named("exhaustiveFacetsCount")
        public var exhaustiveFacetsCount: Bool
        @Named("processingTimeMS")
        public var processingTimeMs: Int64?

        public init(facetHits: [Algolia.SearchForFacetValuesResponse.FacetHits], exhaustiveFacetsCount: Bool, processingTimeMs: Int64? = nil) {
            self.facetHits = facetHits
            self.exhaustiveFacetsCount = exhaustiveFacetsCount
            self.processingTimeMs = processingTimeMs
        }
    }
}

extension Algolia.SearchForFacetValuesResponse {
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
