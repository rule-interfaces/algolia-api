import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoughtTogetherQuery: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public var threshold: Double
        public let model: Algolia.BoughtTogetherQuery.Model
        @Named("objectID")
        public var objectId: String
        @Named("maxRecommendations")
        public var maxRecommendations: Int64?
        @Named("queryParameters")
        public var queryParameters: Algolia.RecommendSearchParams?
        @Named("fallbackParameters")
        public var fallbackParameters: Algolia.FallbackParams?

        @inline(never)
        public init(
            indexName: String,
            threshold: Double,
            objectId: String,
            maxRecommendations: Int64? = nil,
            queryParameters: Algolia.RecommendSearchParams? = nil,
            fallbackParameters: Algolia.FallbackParams? = nil
        ) {
            self.indexName = indexName
            self.threshold = threshold
            self.objectId = objectId
            self.maxRecommendations = maxRecommendations
            self.queryParameters = queryParameters
            self.fallbackParameters = fallbackParameters
            self.model = .boughtTogether
        }

        private init(
            indexName: String,
            threshold: Double,
            model: Algolia.BoughtTogetherQuery.Model,
            objectId: String,
            maxRecommendations: Int64?,
            queryParameters: Algolia.RecommendSearchParams?,
            fallbackParameters: Algolia.FallbackParams?
        ) {
            self.indexName = indexName
            self.threshold = threshold
            self.model = model
            self.objectId = objectId
            self.maxRecommendations = maxRecommendations
            self.queryParameters = queryParameters
            self.fallbackParameters = fallbackParameters
        }
    }
}

extension Algolia.BoughtTogetherQuery.Model {
    public var description: String { rawValue }
}

extension Algolia.BoughtTogetherQuery {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boughtTogether = "bought-together"
    }
}
