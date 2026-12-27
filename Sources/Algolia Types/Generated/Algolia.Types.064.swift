import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendedForYouQuery: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public var threshold: Double
        public let model: Algolia.RecommendedForYouQuery.Model
        @Named("queryParameters")
        public var queryParameters: Algolia.RecommendedForYouQueryParameters
        @Named("maxRecommendations")
        public var maxRecommendations: Int64?

        public init(indexName: String, threshold: Double, queryParameters: Algolia.RecommendedForYouQueryParameters, maxRecommendations: Int64? = nil) {
            self.indexName = indexName
            self.threshold = threshold
            self.queryParameters = queryParameters
            self.maxRecommendations = maxRecommendations
            self.model = .recommendedForYou
        }

        private init(indexName: String, threshold: Double, model: Algolia.RecommendedForYouQuery.Model, queryParameters: Algolia.RecommendedForYouQueryParameters, maxRecommendations: Int64?) {
            self.indexName = indexName
            self.threshold = threshold
            self.model = model
            self.queryParameters = queryParameters
            self.maxRecommendations = maxRecommendations
        }
    }
}

extension Algolia.RecommendedForYouQuery.Model {
    public var description: String { rawValue }
}

extension Algolia.RecommendedForYouQuery {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recommendedForYou = "recommended-for-you"
    }
}
