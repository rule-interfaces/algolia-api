public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDataResponse: Hashable, Sendable, JSON.Coded {
        public var conversations: [Algolia.Agent.Studio.ConversationFullResponse]
        public var memories: [Algolia.Agent.Studio.MemoryRecord]

        public init(conversations: [Algolia.Agent.Studio.ConversationFullResponse], memories: [Algolia.Agent.Studio.MemoryRecord]) {
            self.conversations = conversations
            self.memories = memories
        }
    }
}
