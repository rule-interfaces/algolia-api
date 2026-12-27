public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendConsequence: Hashable, Sendable, JSON.Coded {
        public var hide: [Algolia.HideConsequenceObject]?
        public var promote: [Algolia.PromoteConsequenceObject]?
        public var params: Algolia.ParamsConsequence?

        public init(hide: [Algolia.HideConsequenceObject]? = nil, promote: [Algolia.PromoteConsequenceObject]? = nil, params: Algolia.ParamsConsequence? = nil) {
            self.hide = hide
            self.promote = promote
            self.params = params
        }
    }
}
