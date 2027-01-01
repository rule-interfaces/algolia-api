import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookingSimilarQuery: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public var threshold: Double
        public let model: Algolia.LookingSimilarQuery.Model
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
            self.model = .lookingSimilar
        }

        private init(
            indexName: String,
            threshold: Double,
            model: Algolia.LookingSimilarQuery.Model,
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

extension Algolia.LookingSimilarQuery.Model {
    public var description: String { rawValue }
}

extension Algolia.LookingSimilarQuery {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lookingSimilar = "looking-similar"
    }
}
