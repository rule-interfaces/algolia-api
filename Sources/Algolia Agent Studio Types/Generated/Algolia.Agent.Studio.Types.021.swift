public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextResponse: Hashable, Sendable, JSON.Coded {
        public var messages: Algolia.Agent.Studio.MessagesUnion
        public var stats: Algolia.Agent.Studio.ContextStats
        public var compaction: Algolia.Agent.Studio.CompactionStats?

        public init(messages: Algolia.Agent.Studio.MessagesUnion, stats: Algolia.Agent.Studio.ContextStats, compaction: Algolia.Agent.Studio.CompactionStats? = nil) {
            self.messages = messages
            self.stats = stats
            self.compaction = compaction
        }
    }
}
