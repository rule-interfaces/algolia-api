public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetOrdering: Hashable, Sendable, JSON.Coded {
        public var facets: Algolia.Facets?
        public var values: [String: Algolia.Value]?

        public init(facets: Algolia.Facets? = nil, values: [String: Algolia.Value]? = nil) {
            self.facets = facets
            self.values = values
        }
    }
}

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedirectURL: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}
