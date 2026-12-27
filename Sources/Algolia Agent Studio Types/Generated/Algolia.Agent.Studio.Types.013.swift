import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("agentId")
        public var agentId: String
        @Named("messageId")
        public var messageId: String
        public var vote: Int64
        public var tags: [String]
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var notes: String?
        public var model: String?

        public init(id: String, agentId: String, messageId: String, vote: Int64, tags: [String], createdAt: String, updatedAt: String, notes: String? = nil, model: String? = nil) {
            self.id = id
            self.agentId = agentId
            self.messageId = messageId
            self.vote = vote
            self.tags = tags
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.notes = notes
            self.model = model
        }
    }
}
