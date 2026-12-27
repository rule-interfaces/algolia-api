public import JSON

extension Algolia {
    public enum SearchParams: Hashable, Sendable, JSON.Coded {
        indirect case searchParamsString(Algolia.SearchParamsString)
        indirect case searchParamsObject(Algolia.SearchParamsObject)
        case other(JSON)
    }
}

extension Algolia.SearchParams {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["params"]) { return .searchParamsString(try Algolia.SearchParamsString.coder.parse(json: json)) }
                if json.isObject { return .searchParamsObject(try Algolia.SearchParamsObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchParamsString(let value): try Algolia.SearchParamsString.coder.json(value)
                case .searchParamsObject(let value): try Algolia.SearchParamsObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
