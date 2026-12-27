import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompactionStats: Hashable, Sendable, JSON.Coded {
        public var compacted: Bool
        @Named("chunksProcessed")
        public var chunksProcessed: Int64?
        public var passes: Int64?
        @Named("summarizerPromptTokens")
        public var summarizerPromptTokens: Int64?
        @Named("summarizerCompletionTokens")
        public var summarizerCompletionTokens: Int64?
        @Named("targetTokensEstimate")
        public var targetTokensEstimate: Int64?

        public init(
            compacted: Bool,
            chunksProcessed: Int64? = nil,
            passes: Int64? = nil,
            summarizerPromptTokens: Int64? = nil,
            summarizerCompletionTokens: Int64? = nil,
            targetTokensEstimate: Int64? = nil
        ) {
            self.compacted = compacted
            self.chunksProcessed = chunksProcessed
            self.passes = passes
            self.summarizerPromptTokens = summarizerPromptTokens
            self.summarizerCompletionTokens = summarizerCompletionTokens
            self.targetTokensEstimate = targetTokensEstimate
        }
    }
}
