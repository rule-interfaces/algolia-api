public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Agent {
    public struct AllowedDomains: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let agentId: String
    }
}

extension Algolia.Agent.Studio.Path.V1.Agent {
    public var allowedDomains: Algolia.Agent.Studio.Path.V1.Agent.AllowedDomains { .init(contract: contract, agentId: agentId) }
}

extension Algolia.Agent.Studio.Path.V1.Agent.AllowedDomains {
    public func list() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AllowedDomainListResponse { try await self.contract.v1.agents.allowedDomains.list(agentId: self.agentId) }

    public func create(domain: String) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AllowedDomainResponse {
        try await self.contract.v1.agents.allowedDomains.create(agentId: self.agentId, AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Request.Create(domain: domain))
    }
}
