public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoFacetFilter: Hashable, Sendable, JSON.Coded {
        public var facet: String?
        public var negative: Bool?

        public init(facet: String? = nil, negative: Bool? = nil) {
            self.facet = facet
            self.negative = negative
        }
    }
}
