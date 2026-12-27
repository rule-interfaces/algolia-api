public import JSON

extension Algolia {
    public enum BrowseParams: Hashable, Sendable, JSON.Coded {
        indirect case browseParamsObject(Algolia.BrowseParamsObject)
        indirect case searchParamsString(Algolia.SearchParamsString)
        case other(JSON)
    }
}

extension Algolia.BrowseParams {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["params"]) { return .searchParamsString(try Algolia.SearchParamsString.coder.parse(json: json)) }
                if json.isObject { return .browseParamsObject(try Algolia.BrowseParamsObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .browseParamsObject(let value): try Algolia.BrowseParamsObject.coder.json(value)
                case .searchParamsString(let value): try Algolia.SearchParamsString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
