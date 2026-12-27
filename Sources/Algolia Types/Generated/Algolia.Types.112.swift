public import JSON

extension Algolia {
    public enum SnippetResult: Hashable, Sendable, JSON.Coded {
        indirect case snippetResultOption(Algolia.SnippetResultOption)
        indirect case snippetResultMap([String: Algolia.SnippetResult])
        indirect case list([Algolia.SnippetResult])
        case other(JSON)
    }
}

extension Algolia.SnippetResult {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["value", "matchLevel"]) { return .snippetResultOption(try Algolia.SnippetResultOption.coder.parse(json: json)) }
                if json.isObject { return .snippetResultMap(try JSON.Dictionary(Algolia.SnippetResult.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Algolia.SnippetResult.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .snippetResultOption(let value): try Algolia.SnippetResultOption.coder.json(value)
                case .snippetResultMap(let value): try JSON.Dictionary(Algolia.SnippetResult.coder).json(value)
                case .list(let value): try JSON.Array(Algolia.SnippetResult.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
