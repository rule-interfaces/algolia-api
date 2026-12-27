public import JSON

extension Algolia {
    public enum RequestScope: Hashable, Sendable, JSON.Coded {
        indirect case globalRequestScope(Algolia.GlobalRequestScope)
        indirect case facetRequestScope(Algolia.FacetRequestScope)
        case other(JSON)
    }
}

extension Algolia.RequestScope {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["facetName", "facetValue"]) { return .facetRequestScope(try Algolia.FacetRequestScope.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["global"]) { return .globalRequestScope(try Algolia.GlobalRequestScope.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .globalRequestScope(let value): try Algolia.GlobalRequestScope.coder.json(value)
                case .facetRequestScope(let value): try Algolia.FacetRequestScope.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
