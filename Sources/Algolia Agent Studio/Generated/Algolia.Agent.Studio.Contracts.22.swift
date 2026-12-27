public import Algolia_Agent_Studio_Types
public import JSON

extension Algolia.Agent.Studio.Path.V1 {
    public struct Agents: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public var agents: Algolia.Agent.Studio.Path.V1.Agents { .init(contract: contract) }
}

extension Algolia.Agent.Studio.Path.V1.Agents {
    public func list(page: Int64? = nil, limit: Int64? = nil, providerId: String? = nil) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.PaginatedAgentsResponse {
        try await self.contract.v1.agents.list(AlgoliaAgentStudioContracts.API.V1.Agents.Request.ListQuery(page: page, limit: limit, providerId: providerId))
    }

    public func create(
        name: String,
        instructions: String,
        description: String? = nil,
        providerId: String? = nil,
        model: String? = nil,
        systemPrompt: String? = nil,
        templateType: String? = nil,
        config: JSON? = nil,
        tools: [Algolia.Agent.Studio.ToolConfigInput]? = nil
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse {
        try await self.contract.v1.agents.create(
            AlgoliaAgentStudioContracts.API.V1.Agents.Request.Create(
                name: name,
                instructions: instructions,
                description: description,
                providerId: providerId,
                model: model,
                systemPrompt: systemPrompt,
                templateType: templateType,
                config: config,
                tools: tools
            )
        )
    }
}
