public import JSON

extension Algolia.Agent.Studio {
    public enum FacetFiltersUnion: Hashable, Sendable, JSON.Coded {
        indirect case list([Algolia.Agent.Studio.FacetFiltersUnion])
        indirect case text(String)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.FacetFiltersUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(Algolia.Agent.Studio.FacetFiltersUnion.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Algolia.Agent.Studio.FacetFiltersUnion.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
