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
        startDate: String? = nil,
        endDate: String? = nil,
        includeFeedback: Bool? = nil,
        feedbackVote: Int64? = nil,
        page: Int64? = nil,
        limit: Int64? = nil,
        includeImpactAnalytics: Bool? = nil,
        clicked: Bool? = nil,
        converted: Bool? = nil,
        hasAlgoliaSearch: Bool? = nil,
        ephemeral: Bool? = nil,
        xAlgoliaSecureUserToken: String? = nil
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.PaginatedConversationsResponse {
        try await self.contract.v1.agents.conversations.list(
            agentId: self.agentId,
            AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListQuery(
                startDate: startDate,
                endDate: endDate,
                includeFeedback: includeFeedback,
                feedbackVote: feedbackVote,
                page: page,
                limit: limit,
                includeImpactAnalytics: includeImpactAnalytics,
                clicked: clicked,
                converted: converted,
                hasAlgoliaSearch: hasAlgoliaSearch,
                ephemeral: ephemeral
            ),
            AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListHeaders(xAlgoliaSecureUserToken: xAlgoliaSecureUserToken)
        )
    }

    public func delete(startDate: String? = nil, endDate: String? = nil, ephemeral: Bool? = nil) async throws(Algolia.Agent.Studio.Failure) {
        try await self.contract.v1.agents.conversations.delete(
            agentId: self.agentId,
            AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.DeleteAgentIdQuery(startDate: startDate, endDate: endDate, ephemeral: ephemeral)
        )
    }
}
