import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationUsageResponse: Hashable, Sendable, JSON.Coded {
        @Named("liveConversations")
        public var liveConversations: Int64
        public var limit: Int64
        @Named("atLimit")
        public var atLimit: Bool

        public init(liveConversations: Int64, limit: Int64, atLimit: Bool) {
            self.liveConversations = liveConversations
            self.limit = limit
            self.atLimit = atLimit
        }
    }
}
