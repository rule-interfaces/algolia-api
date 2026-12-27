public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Provider {
    public struct Models: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let providerId: String
    }
}

extension Algolia.Agent.Studio.Path.V1.Provider {
    public var models: Algolia.Agent.Studio.Path.V1.Provider.Models { .init(contract: contract, providerId: providerId) }
}

extension Algolia.Agent.Studio.Path.V1.Provider.Models {
    public func list() async throws(Algolia.Agent.Studio.Failure) -> [String] { try await self.contract.v1.providers.models.list(providerId: self.providerId) }
}
