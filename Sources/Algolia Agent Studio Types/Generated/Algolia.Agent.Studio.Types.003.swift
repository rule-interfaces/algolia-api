import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationFullResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("agentId")
        public var agentId: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var messages: [Algolia.Agent.Studio.MessageResponse]
        public var title: String?
        @Named("lastActivityAt")
        public var lastActivityAt: String?
        @Named("userToken")
        public var userToken: String?
        @Named("isFromDashboard")
        public var isFromDashboard: Bool?
        @Named("messageCount")
        public var messageCount: Int64?
        @Named("totalInputTokens")
        public var totalInputTokens: Int64?
        @Named("totalOutputTokens")
        public var totalOutputTokens: Int64?
        @Named("totalTokens")
        public var totalTokens: Int64?
        @Named("conversationMetadata")
        public var conversationMetadata: Algolia.Agent.Studio.ConversationMetadata?
        public var feedback: [Algolia.Agent.Studio.FeedbackResponse]?
        @Named("impactAnalytics")
        public var impactAnalytics: Algolia.Agent.Studio.ImpactAnalytics?
        @Named("analyticsDegraded")
        public var analyticsDegraded: Bool?
        @Named("isEphemeral")
        public var isEphemeral: Bool?

        public init(
            id: String,
            agentId: String,
            createdAt: String,
            updatedAt: String,
            messages: [Algolia.Agent.Studio.MessageResponse],
            title: String? = nil,
            lastActivityAt: String? = nil,
            userToken: String? = nil,
            isFromDashboard: Bool? = nil,
            messageCount: Int64? = nil,
            totalInputTokens: Int64? = nil,
            totalOutputTokens: Int64? = nil,
            totalTokens: Int64? = nil,
            conversationMetadata: Algolia.Agent.Studio.ConversationMetadata? = nil,
            feedback: [Algolia.Agent.Studio.FeedbackResponse]? = nil,
            impactAnalytics: Algolia.Agent.Studio.ImpactAnalytics? = nil,
            analyticsDegraded: Bool? = nil,
            isEphemeral: Bool? = nil
        ) {
            self.id = id
            self.agentId = agentId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.messages = messages
            self.title = title
            self.lastActivityAt = lastActivityAt
            self.userToken = userToken
            self.isFromDashboard = isFromDashboard
            self.messageCount = messageCount
            self.totalInputTokens = totalInputTokens
            self.totalOutputTokens = totalOutputTokens
            self.totalTokens = totalTokens
            self.conversationMetadata = conversationMetadata
            self.feedback = feedback
            self.impactAnalytics = impactAnalytics
            self.analyticsDegraded = analyticsDegraded
            self.isEphemeral = isEphemeral
        }
    }
}
