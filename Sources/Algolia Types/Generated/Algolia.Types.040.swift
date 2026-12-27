public import JSON

extension Algolia {
    public enum HighlightResult: Hashable, Sendable, JSON.Coded {
        indirect case highlightResultOption(Algolia.HighlightResultOption)
        indirect case highlightResultMap([String: Algolia.HighlightResult])
        indirect case list([Algolia.HighlightResult])
        case other(JSON)
    }
}

extension Algolia.HighlightResult {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["value", "matchLevel", "matchedWords"]) { return .highlightResultOption(try Algolia.HighlightResultOption.coder.parse(json: json)) }
                if json.isObject { return .highlightResultMap(try JSON.Dictionary(Algolia.HighlightResult.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Algolia.HighlightResult.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .highlightResultOption(let value): try Algolia.HighlightResultOption.coder.json(value)
                case .highlightResultMap(let value): try JSON.Dictionary(Algolia.HighlightResult.coder).json(value)
                case .list(let value): try JSON.Array(Algolia.HighlightResult.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
