public import JSON

extension Algolia {
    public enum RecommendationsHit: Hashable, Sendable, JSON.Coded {
        indirect case recommendHit(Algolia.RecommendHit)
        indirect case trendingFacetHit(Algolia.TrendingFacetHit)
        case other(JSON)
    }
}

extension Algolia.RecommendationsHit {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["facetName", "facetValue"]) { return .trendingFacetHit(try Algolia.TrendingFacetHit.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["objectID"]) { return .recommendHit(try Algolia.RecommendHit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .recommendHit(let value): try Algolia.RecommendHit.coder.json(value)
                case .trendingFacetHit(let value): try Algolia.TrendingFacetHit.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
