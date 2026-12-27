import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalizationScores: Hashable, Sendable, JSON.Coded {
        @Named("filtersScore")
        public var filtersScore: Int64?
        @Named("rankingScore")
        public var rankingScore: Int64?
        public var score: Int64?

        public init(filtersScore: Int64? = nil, rankingScore: Int64? = nil, score: Int64? = nil) {
            self.filtersScore = filtersScore
            self.rankingScore = rankingScore
            self.score = score
        }
    }
}
