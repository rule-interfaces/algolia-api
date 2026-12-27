public import JSON

extension Algolia {
    public enum RecommendationsRequest: Hashable, Sendable, JSON.Coded {
        indirect case boughtTogetherQuery(Algolia.BoughtTogetherQuery)
        indirect case relatedQuery(Algolia.RelatedQuery)
        indirect case trendingItemsQuery(Algolia.TrendingItemsQuery)
        indirect case trendingFacetsQuery(Algolia.TrendingFacetsQuery)
        indirect case lookingSimilarQuery(Algolia.LookingSimilarQuery)
        indirect case recommendedForYouQuery(Algolia.RecommendedForYouQuery)
        case other(JSON)
    }
}

extension Algolia.RecommendationsRequest {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["model"] == .string("bought-together") { return .boughtTogetherQuery(try Algolia.BoughtTogetherQuery.coder.parse(json: json)) }
                if json.isObject && json["model"] == .string("related-products") { return .relatedQuery(try Algolia.RelatedQuery.coder.parse(json: json)) }
                if json.isObject && json["model"] == .string("trending-facets") { return .trendingFacetsQuery(try Algolia.TrendingFacetsQuery.coder.parse(json: json)) }
                if json.isObject && json["model"] == .string("looking-similar") { return .lookingSimilarQuery(try Algolia.LookingSimilarQuery.coder.parse(json: json)) }
                if json.isObject && json["model"] == .string("recommended-for-you") { return .recommendedForYouQuery(try Algolia.RecommendedForYouQuery.coder.parse(json: json)) }
                if json.isObject && json["model"] == .string("trending-items") { return .trendingItemsQuery(try Algolia.TrendingItemsQuery.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .boughtTogetherQuery(let value): try Algolia.BoughtTogetherQuery.coder.json(value)
                case .relatedQuery(let value): try Algolia.RelatedQuery.coder.json(value)
                case .trendingItemsQuery(let value): try Algolia.TrendingItemsQuery.coder.json(value)
                case .trendingFacetsQuery(let value): try Algolia.TrendingFacetsQuery.coder.json(value)
                case .lookingSimilarQuery(let value): try Algolia.LookingSimilarQuery.coder.json(value)
                case .recommendedForYouQuery(let value): try Algolia.RecommendedForYouQuery.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
