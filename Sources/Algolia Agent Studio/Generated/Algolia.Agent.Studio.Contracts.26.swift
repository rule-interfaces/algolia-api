public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1 {
    public struct Providers: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public var providers: Algolia.Agent.Studio.Path.V1.Providers { .init(contract: contract) }
}

extension Algolia.Agent.Studio.Path.V1.Providers {
    public func list(page: Int64? = nil, limit: Int64? = nil) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.PaginatedProviderAuthenticationsResponse {
        try await self.contract.v1.providers.list(AlgoliaAgentStudioContracts.API.V1.Providers.Request.ListQuery(page: page, limit: limit))
    }

    public func create(
        name: String,
        providerName: AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create.ProviderName,
        input: Algolia.Agent.Studio.InputUnion
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ProviderAuthenticationResponse {
        try await self.contract.v1.providers.create(AlgoliaAgentStudioContracts.API.V1.Providers.Request.Create(name: name, providerName: providerName, input: input))
    }
}
