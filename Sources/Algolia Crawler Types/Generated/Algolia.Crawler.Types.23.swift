public import JSON

extension Algolia.Crawler {
    public enum ReRankingApplyFilter: Hashable, Sendable, JSON.Coded {
        indirect case list([Algolia.Crawler.ReRankingApplyFilter])
        indirect case text(String)
        case other(JSON)
    }
}

extension Algolia.Crawler.ReRankingApplyFilter {
    public static var coder: Algolia.Crawler.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Algolia.Crawler.ReRankingApplyFilter.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Algolia.Crawler.ReRankingApplyFilter.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
