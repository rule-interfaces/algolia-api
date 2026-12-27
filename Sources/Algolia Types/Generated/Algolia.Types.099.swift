import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrendingFacetHit: Hashable, Sendable, JSON.Coded {
        @Named("facetName")
        public var facetName: String
        @Named("facetValue")
        public var facetValue: String
        @Named("_score")
        public var score: Double?

        public init(facetName: String, facetValue: String, score: Double? = nil) {
            self.facetName = facetName
            self.facetValue = facetValue
            self.score = score
        }
    }
}
