import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrendingFacetsQuery: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public var threshold: Double
        @Named("facetName")
        public var facetName: String
        public let model: Algolia.TrendingFacetsQuery.Model
        @Named("maxRecommendations")
        public var maxRecommendations: Int64?

        public init(indexName: String, threshold: Double, facetName: String, maxRecommendations: Int64? = nil) {
            self.indexName = indexName
            self.threshold = threshold
            self.facetName = facetName
            self.maxRecommendations = maxRecommendations
            self.model = .trendingFacets
        }

        private init(indexName: String, threshold: Double, facetName: String, model: Algolia.TrendingFacetsQuery.Model, maxRecommendations: Int64?) {
            self.indexName = indexName
            self.threshold = threshold
            self.facetName = facetName
            self.model = model
            self.maxRecommendations = maxRecommendations
        }
    }
}

extension Algolia.TrendingFacetsQuery.Model {
    public var description: String { rawValue }
}

extension Algolia.TrendingFacetsQuery {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trendingFacets = "trending-facets"
    }
}
