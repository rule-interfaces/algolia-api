public import JSON

extension Algolia {
    public enum InnerFeedID: Hashable, Sendable, JSON.Coded {
        indirect case feedInjection(Algolia.FeedInjection)
        indirect case feedPassthrough(Algolia.FeedPassthrough)
        case other(JSON)
    }
}

extension Algolia.InnerFeedID {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["injection"]) { return .feedInjection(try Algolia.FeedInjection.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["passthrough"]) { return .feedPassthrough(try Algolia.FeedPassthrough.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .feedInjection(let value): try Algolia.FeedInjection.coder.json(value)
                case .feedPassthrough(let value): try Algolia.FeedPassthrough.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
