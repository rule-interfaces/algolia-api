public import Algolia_Agent_Studio_Types
public import HTTP
public import HTTP_Router_Interface
public import JSON

extension Algolia.Agent.Studio.Path.V1 {
    public struct Agent: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let agentId: String
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public func agent(_ agentId: String) -> Algolia.Agent.Studio.Path.V1.Agent { .init(contract: contract, agentId: agentId) }
}

extension Algolia.Agent.Studio.Path.V1.Agent {
    public func get() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse { try await self.contract.v1.agents.get(agentId: self.agentId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        providerId: String? = nil,
        model: String? = nil,
        instructions: String? = nil,
        systemPrompt: String? = nil,
        config: JSON? = nil,
        tools: [Algolia.Agent.Studio.ToolConfigInput]? = nil,
        templateType: String? = nil
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse {
        try await self.contract.v1.agents.update(
            agentId: self.agentId,
            AlgoliaAgentStudioContracts.API.V1.Agents.Request.Update(
                name: name,
                description: description,
                providerId: providerId,
                model: model,
                instructions: instructions,
                systemPrompt: systemPrompt,
                config: config,
                tools: tools,
                templateType: templateType
            )
        )
    }

    public func delete() async throws(Algolia.Agent.Studio.Failure) { try await self.contract.v1.agents.delete(agentId: self.agentId) }

    public func completions(
        _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery,
        _ headers: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders,
        _ request: Algolia.Agent.Studio.AgentCompletionRequestUnion
    ) async throws(Algolia.Agent.Studio.Failure) -> JSON {
        try await self.contract.v1.agents.completions(agentId: self.agentId, query, headers, request)
    }

    public func completionsStream(
        _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsQuery,
        _ headers: AlgoliaAgentStudioContracts.API.V1.Agents.Request.CompletionsHeaders,
        _ request: Algolia.Agent.Studio.AgentCompletionRequestUnion
    ) async throws(Algolia.Agent.Studio.Failure) -> HTTP.Stream<JSON, Algolia.Agent.Studio.Failure> {
        try await self.contract.v1.agents.completionsStream(agentId: self.agentId, query, headers, request)
    }

    public func publish() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse { try await self.contract.v1.agents.publish(agentId: self.agentId) }

    public func tasks(
        _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Request.TasksQuery,
        _ request: AlgoliaAgentStudioContracts.API.V1.Agents.Request.Tasks
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.TaskResponse {
        try await self.contract.v1.agents.tasks(agentId: self.agentId, query, request)
    }

    public func unpublish() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AgentWithVersionResponse { try await self.contract.v1.agents.unpublish(agentId: self.agentId) }
}
