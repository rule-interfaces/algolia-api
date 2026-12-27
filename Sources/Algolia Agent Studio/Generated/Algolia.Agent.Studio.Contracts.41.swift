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
        _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetQuery,
        _ headers: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetHeaders
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ConversationFullResponse {
        try await self.contract.v1.agents.conversations.get(agentId: self.agentId, conversationId: self.conversationId, query, headers)
    }

    public func delete() async throws(Algolia.Agent.Studio.Failure) { try await self.contract.v1.agents.conversations.delete(agentId: self.agentId, conversationId: self.conversationId) }
}
