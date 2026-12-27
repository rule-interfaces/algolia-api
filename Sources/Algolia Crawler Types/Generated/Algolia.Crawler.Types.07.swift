public import JSON

extension Algolia.Crawler {
    public enum Login: Hashable, Sendable, JSON.Coded {
        indirect case fetchRequest(Algolia.Crawler.FetchRequest)
        indirect case browserRequest(Algolia.Crawler.BrowserRequest)
        indirect case oauthRequest(Algolia.Crawler.OauthRequest)
        case other(JSON)
    }
}

extension Algolia.Crawler.Login {
    public static var coder: Algolia.Crawler.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Crawler.has(json, ["url", "username", "password"]) { return .browserRequest(try Algolia.Crawler.BrowserRequest.coder.parse(json: json)) }
                if json.isObject && Algolia.Crawler.has(json, ["url"]) { return .fetchRequest(try Algolia.Crawler.FetchRequest.coder.parse(json: json)) }
                if json.isObject && Algolia.Crawler.has(json, ["accessTokenRequest"]) { return .oauthRequest(try Algolia.Crawler.OauthRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fetchRequest(let value): try Algolia.Crawler.FetchRequest.coder.json(value)
                case .browserRequest(let value): try Algolia.Crawler.BrowserRequest.coder.json(value)
                case .oauthRequest(let value): try Algolia.Crawler.OauthRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
