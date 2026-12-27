public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Agent {
    public struct Conversations: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let agentId: String
    }
}

extension Algolia.Agent.Studio.Path.V1.Agent {
    public var conversations: Algolia.Agent.Studio.Path.V1.Agent.Conversations { .init(contract: contract, agentId: agentId) }
}

extension Algolia.Agent.Studio.Path.V1.Agent.Conversations {
    public func list(
        _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListQuery,
        _ headers: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListHeaders
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.PaginatedConversationsResponse {
        try await self.contract.v1.agents.conversations.list(agentId: self.agentId, query, headers)
    }

    public func delete(startDate: String? = nil, endDate: String? = nil, ephemeral: Bool? = nil) async throws(Algolia.Agent.Studio.Failure) {
        try await self.contract.v1.agents.conversations.delete(
            agentId: self.agentId,
            AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.DeleteAgentIdQuery(startDate: startDate, endDate: endDate, ephemeral: ephemeral)
        )
    }
}
