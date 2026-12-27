public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Agent {
    public struct Domain: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let agentId: String
        package let domainId: String
    }
}

extension Algolia.Agent.Studio.Path.V1.Agent {
    public func domain(_ domainId: String) -> Algolia.Agent.Studio.Path.V1.Agent.Domain { .init(contract: contract, agentId: agentId, domainId: domainId) }
}

extension Algolia.Agent.Studio.Path.V1.Agent.Domain {
    public func get() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AllowedDomainResponse {
        try await self.contract.v1.agents.allowedDomains.get(agentId: self.agentId, domainId: self.domainId)
    }

    public func delete() async throws(Algolia.Agent.Studio.Failure) { try await self.contract.v1.agents.allowedDomains.delete(agentId: self.agentId, domainId: self.domainId) }
}
