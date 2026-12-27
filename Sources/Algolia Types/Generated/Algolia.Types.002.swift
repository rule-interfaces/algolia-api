public import JSON

extension Algolia {
    public enum SearchResult: Hashable, Sendable, JSON.Coded {
        indirect case searchResponse(Algolia.SearchResponse)
        indirect case searchForFacetValuesResponse(Algolia.SearchForFacetValuesResponse)
        indirect case searchResponsePartial(Algolia.SearchResponsePartial)
        case other(JSON)
    }
}

extension Algolia.SearchResult {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["facetHits", "exhaustiveFacetsCount"]) {
                    return .searchForFacetValuesResponse(try Algolia.SearchForFacetValuesResponse.coder.parse(json: json))
                }
                if json.isObject && Algolia.has(json, ["hits"]) { return .searchResponse(try Algolia.SearchResponse.coder.parse(json: json)) }
                if json.isObject { return .searchResponsePartial(try Algolia.SearchResponsePartial.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchResponse(let value): try Algolia.SearchResponse.coder.json(value)
                case .searchForFacetValuesResponse(let value): try Algolia.SearchForFacetValuesResponse.coder.json(value)
                case .searchResponsePartial(let value): try Algolia.SearchResponsePartial.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
