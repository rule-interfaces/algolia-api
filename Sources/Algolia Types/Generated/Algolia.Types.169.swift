import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InjectionMainRecommend: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public let model: Algolia.InjectionMainRecommend.Model
        public var threshold: Int64
        @Named("queryParameters")
        public var queryParameters: Algolia.MainInjectionQueryParameters?
        @Named("fallbackParameters")
        public var fallbackParameters: Algolia.MainInjectionQueryParameters?

        @inline(never)
        public init(indexName: String, threshold: Int64, queryParameters: Algolia.MainInjectionQueryParameters? = nil, fallbackParameters: Algolia.MainInjectionQueryParameters? = nil) {
            self.indexName = indexName
            self.threshold = threshold
            self.queryParameters = queryParameters
            self.fallbackParameters = fallbackParameters
            self.model = .trendingItems
        }

        private init(
            indexName: String,
            model: Algolia.InjectionMainRecommend.Model,
            threshold: Int64,
            queryParameters: Algolia.MainInjectionQueryParameters?,
            fallbackParameters: Algolia.MainInjectionQueryParameters?
        ) {
            self.indexName = indexName
            self.model = model
            self.threshold = threshold
            self.queryParameters = queryParameters
            self.fallbackParameters = fallbackParameters
        }
    }
}

extension Algolia.InjectionMainRecommend.Model {
    public var description: String { rawValue }
}

extension Algolia.InjectionMainRecommend {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trendingItems = "trending-items"
    }
}
