import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionHit: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        @Named("_highlightResult")
        public var highlightResult: [String: Algolia.HighlightResult]?
        @Named("_snippetResult")
        public var snippetResult: [String: Algolia.SnippetResult]?
        @Named("_rankingInfo")
        public var rankingInfo: Algolia.HitRankingInfo?
        @Named("_distinctSeqID")
        public var distinctSeqId: Int64?
        @Named("_extra")
        public var extra: Algolia.HitMetadata?
        @Rest
        public var additional: [String: JSON]

        public init(
            objectId: String,
            highlightResult: [String: Algolia.HighlightResult]? = nil,
            snippetResult: [String: Algolia.SnippetResult]? = nil,
            rankingInfo: Algolia.HitRankingInfo? = nil,
            distinctSeqId: Int64? = nil,
            extra: Algolia.HitMetadata? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.objectId = objectId
            self.highlightResult = highlightResult
            self.snippetResult = snippetResult
            self.rankingInfo = rankingInfo
            self.distinctSeqId = distinctSeqId
            self.extra = extra
            self.additional = additional
        }
    }
}
