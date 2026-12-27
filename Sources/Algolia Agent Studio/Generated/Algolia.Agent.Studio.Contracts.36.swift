public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Agent.AllowedDomains {
    public struct Bulk: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let agentId: String
    }
}

extension Algolia.Agent.Studio.Path.V1.Agent.AllowedDomains {
    public var bulk: Algolia.Agent.Studio.Path.V1.Agent.AllowedDomains.Bulk { .init(contract: contract, agentId: agentId) }
}

extension Algolia.Agent.Studio.Path.V1.Agent.AllowedDomains.Bulk {
    public func create(domains: [String]) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AllowedDomainListResponse {
        try await self.contract.v1.agents.allowedDomains.bulk.create(agentId: self.agentId, AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request.Create(domains: domains))
    }

    public func delete(domainIds: [String]) async throws(Algolia.Agent.Studio.Failure) {
        try await self.contract.v1.agents.allowedDomains.bulk.delete(agentId: self.agentId, AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request.Delete(domainIds: domainIds))
    }
}
