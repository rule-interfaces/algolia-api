public import JSON

extension Algolia.Agent.Studio {
    public enum NumericFiltersUnion: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Algolia.Agent.Studio.NumericFiltersUnion?])
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.NumericFiltersUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.Optional(Algolia.Agent.Studio.NumericFiltersUnion.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(JSON.Optional(Algolia.Agent.Studio.NumericFiltersUnion.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
