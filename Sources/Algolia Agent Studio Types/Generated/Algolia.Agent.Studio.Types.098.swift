public import JSON

extension Algolia.Agent.Studio {
    public enum FacetsUnion: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case facets(Algolia.Agent.Studio.Facets)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.FacetsUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .facets(try Algolia.Agent.Studio.Facets.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .facets(let value): try Algolia.Agent.Studio.Facets.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
