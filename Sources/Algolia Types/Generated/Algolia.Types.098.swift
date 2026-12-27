import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendHit: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        @Named("_highlightResult")
        public var highlightResult: [String: Algolia.HighlightResult]?
        @Named("_snippetResult")
        public var snippetResult: [String: Algolia.SnippetResult]?
        @Named("_rankingInfo")
        public var rankingInfo: Algolia.RankingInfo?
        @Named("_distinctSeqID")
        public var distinctSeqId: Int64?
        @Named("_score")
        public var score: Double?
        @Rest
        public var additional: [String: JSON]

        public init(
            objectId: String,
            highlightResult: [String: Algolia.HighlightResult]? = nil,
            snippetResult: [String: Algolia.SnippetResult]? = nil,
            rankingInfo: Algolia.RankingInfo? = nil,
            distinctSeqId: Int64? = nil,
            score: Double? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.objectId = objectId
            self.highlightResult = highlightResult
            self.snippetResult = snippetResult
            self.rankingInfo = rankingInfo
            self.distinctSeqId = distinctSeqId
            self.score = score
            self.additional = additional
        }
    }
}
