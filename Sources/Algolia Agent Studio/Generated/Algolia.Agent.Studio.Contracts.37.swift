public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Agent {
    public struct Cache: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let agentId: String
    }
}

extension Algolia.Agent.Studio.Path.V1.Agent {
    public var cache: Algolia.Agent.Studio.Path.V1.Agent.Cache { .init(contract: contract, agentId: agentId) }
}

extension Algolia.Agent.Studio.Path.V1.Agent.Cache {
    public func delete(before: String? = nil) async throws(Algolia.Agent.Studio.Failure) {
        try await self.contract.v1.agents.cache.delete(agentId: self.agentId, AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Request.DeleteQuery(before: before))
    }
}
