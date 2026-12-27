public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1 {
    public struct SecretKeys: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public var secretKeys: Algolia.Agent.Studio.Path.V1.SecretKeys { .init(contract: contract) }
}

extension Algolia.Agent.Studio.Path.V1.SecretKeys {
    public func list(page: Int64? = nil, limit: Int64? = nil) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.PaginatedSecretKeysResponse {
        try await self.contract.v1.secretKeys.list(AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.ListQuery(page: page, limit: limit))
    }

    public func create(name: String, agentIds: [String]? = nil) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.SecretKeyResponse {
        try await self.contract.v1.secretKeys.create(AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.Create(name: name, agentIds: agentIds))
    }
}
