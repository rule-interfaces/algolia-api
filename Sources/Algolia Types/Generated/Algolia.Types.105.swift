public import JSON

extension Algolia {
    public enum AutomaticFacetFilters: Hashable, Sendable, JSON.Coded {
        indirect case automaticFacetFilterList([Algolia.AutomaticFacetFilter])
        indirect case textList([String])
        case other(JSON)
    }
}

extension Algolia.AutomaticFacetFilters {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .automaticFacetFilterList(try JSON.Array(Algolia.AutomaticFacetFilter.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .textList(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .automaticFacetFilterList(let value): try JSON.Array(Algolia.AutomaticFacetFilter.coder).json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
