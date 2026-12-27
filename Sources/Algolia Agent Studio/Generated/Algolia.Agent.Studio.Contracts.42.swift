public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1 {
    public struct Provider: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let providerId: String
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public func provider(_ providerId: String) -> Algolia.Agent.Studio.Path.V1.Provider { .init(contract: contract, providerId: providerId) }
}

extension Algolia.Agent.Studio.Path.V1.Provider {
    public func get() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ProviderAuthenticationResponse { try await self.contract.v1.providers.get(providerId: self.providerId) }

    public func update(name: String? = nil, input: Algolia.Agent.Studio.ProviderInput? = nil) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ProviderAuthenticationResponse {
        try await self.contract.v1.providers.update(providerId: self.providerId, AlgoliaAgentStudioContracts.API.V1.Providers.Request.Update(name: name, input: input))
    }

    public func delete() async throws(Algolia.Agent.Studio.Failure) { try await self.contract.v1.providers.delete(providerId: self.providerId) }
}
