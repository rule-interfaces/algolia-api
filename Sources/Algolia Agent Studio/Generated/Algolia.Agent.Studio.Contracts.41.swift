public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Agent {
    public struct Conversation: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let agentId: String
        package let conversationId: String
    }
}

extension Algolia.Agent.Studio.Path.V1.Agent {
    public func conversation(_ conversationId: String) -> Algolia.Agent.Studio.Path.V1.Agent.Conversation { .init(contract: contract, agentId: agentId, conversationId: conversationId) }
}

extension Algolia.Agent.Studio.Path.V1.Agent.Conversation {
    public func get(
        includeFeedback: Bool? = nil,
        includeMessageEvents: Bool? = nil,
        includeImpactAnalytics: Bool? = nil,
        xAlgoliaSecureUserToken: String? = nil
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ConversationFullResponse {
        try await self.contract.v1.agents.conversations.get(
            agentId: self.agentId,
            conversationId: self.conversationId,
            AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetQuery(
                includeFeedback: includeFeedback,
                includeMessageEvents: includeMessageEvents,
                includeImpactAnalytics: includeImpactAnalytics
            ),
            AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetHeaders(xAlgoliaSecureUserToken: xAlgoliaSecureUserToken)
        )
    }

    public func delete() async throws(Algolia.Agent.Studio.Failure) { try await self.contract.v1.agents.conversations.delete(agentId: self.agentId, conversationId: self.conversationId) }
}
