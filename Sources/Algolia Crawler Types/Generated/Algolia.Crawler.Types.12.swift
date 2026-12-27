public import JSON

extension Algolia.Crawler {
    public enum GetCrawlerResponse: Hashable, Sendable, JSON.Coded {
        indirect case baseResponse(Algolia.Crawler.BaseResponse)
        indirect case withConfiguration(Algolia.Crawler.WithConfiguration)
        case other(JSON)
    }
}

extension Algolia.Crawler.GetCrawlerResponse {
    public static var coder: Algolia.Crawler.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Crawler.has(json, ["name", "createdAt", "updatedAt", "running", "reindexing", "blocked", "config"]) {
                    return .withConfiguration(try Algolia.Crawler.WithConfiguration.coder.parse(json: json))
                }
                if json.isObject && Algolia.Crawler.has(json, ["name", "createdAt", "updatedAt", "running", "reindexing", "blocked"]) {
                    return .baseResponse(try Algolia.Crawler.BaseResponse.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .baseResponse(let value): try Algolia.Crawler.BaseResponse.coder.json(value)
                case .withConfiguration(let value): try Algolia.Crawler.WithConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
