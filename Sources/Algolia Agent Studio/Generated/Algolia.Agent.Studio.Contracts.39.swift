public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Agent.Conversations {
    public struct Export: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let agentId: String
    }
}

extension Algolia.Agent.Studio.Path.V1.Agent.Conversations {
    public var export: Algolia.Agent.Studio.Path.V1.Agent.Conversations.Export { .init(contract: contract, agentId: agentId) }
}

extension Algolia.Agent.Studio.Path.V1.Agent.Conversations.Export {
    public func list(
        startDate: String? = nil,
        endDate: String? = nil,
        ephemeral: Bool? = nil,
        xAlgoliaSecureUserToken: String? = nil
    ) async throws(Algolia.Agent.Studio.Failure) -> [Algolia.Agent.Studio.ConversationFullResponse] {
        try await self.contract.v1.agents.conversations.export.list(
            agentId: self.agentId,
            AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListQuery(startDate: startDate, endDate: endDate, ephemeral: ephemeral),
            AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListHeaders(xAlgoliaSecureUserToken: xAlgoliaSecureUserToken)
        )
    }
}
