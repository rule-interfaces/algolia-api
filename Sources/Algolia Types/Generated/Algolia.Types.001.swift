public import JSON

extension Algolia {
    public enum SearchQuery: Hashable, Sendable, JSON.Coded {
        indirect case searchForHits(Algolia.SearchForHits)
        indirect case searchForFacets(Algolia.SearchForFacets)
        case other(JSON)
    }
}

extension Algolia.SearchQuery {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("facet") { return .searchForFacets(try Algolia.SearchForFacets.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("default") { return .searchForHits(try Algolia.SearchForHits.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchForHits(let value): try Algolia.SearchForHits.coder.json(value)
                case .searchForFacets(let value): try Algolia.SearchForFacets.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
