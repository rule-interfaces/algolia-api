public import JSON

extension Algolia {
    public enum FeedResult: Hashable, Sendable, JSON.Coded {
        indirect case searchResultsItem(Algolia.SearchResultsItem)
        indirect case passthroughResult(Algolia.PassthroughResult)
        case other(JSON)
    }
}

extension Algolia.FeedResult {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["compositions"]) { return .searchResultsItem(try Algolia.SearchResultsItem.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["payload"]) { return .passthroughResult(try Algolia.PassthroughResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchResultsItem(let value): try Algolia.SearchResultsItem.coder.json(value)
                case .passthroughResult(let value): try Algolia.PassthroughResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
