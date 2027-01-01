import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrendingItemsQuery: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public var threshold: Double
        public let model: Algolia.TrendingItemsQuery.Model
        @Named("maxRecommendations")
        public var maxRecommendations: Int64?
        @Named("queryParameters")
        public var queryParameters: Algolia.RecommendSearchParams?
        @Named("facetName")
        public var facetName: String?
        @Named("facetValue")
        public var facetValue: String?
        @Named("fallbackParameters")
        public var fallbackParameters: Algolia.FallbackParams?

        @inline(never)
        public init(
            indexName: String,
            threshold: Double,
            maxRecommendations: Int64? = nil,
            queryParameters: Algolia.RecommendSearchParams? = nil,
            facetName: String? = nil,
            facetValue: String? = nil,
            fallbackParameters: Algolia.FallbackParams? = nil
        ) {
            self.indexName = indexName
            self.threshold = threshold
            self.maxRecommendations = maxRecommendations
            self.queryParameters = queryParameters
            self.facetName = facetName
            self.facetValue = facetValue
            self.fallbackParameters = fallbackParameters
            self.model = .trendingItems
        }

        private init(
            indexName: String,
            threshold: Double,
            model: Algolia.TrendingItemsQuery.Model,
            maxRecommendations: Int64?,
            queryParameters: Algolia.RecommendSearchParams?,
            facetName: String?,
            facetValue: String?,
            fallbackParameters: Algolia.FallbackParams?
        ) {
            self.indexName = indexName
            self.threshold = threshold
            self.model = model
            self.maxRecommendations = maxRecommendations
            self.queryParameters = queryParameters
            self.facetName = facetName
            self.facetValue = facetValue
            self.fallbackParameters = fallbackParameters
        }
    }
}

extension Algolia.TrendingItemsQuery.Model {
    public var description: String { rawValue }
}

extension Algolia.TrendingItemsQuery {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trendingItems = "trending-items"
    }
}
