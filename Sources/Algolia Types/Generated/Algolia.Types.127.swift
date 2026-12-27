public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticFacetFilter: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var score: Int64?
        public var disjunctive: Bool?

        public init(facet: String, score: Int64? = nil, disjunctive: Bool? = nil) {
            self.facet = facet
            self.score = score
            self.disjunctive = disjunctive
        }
    }
}
