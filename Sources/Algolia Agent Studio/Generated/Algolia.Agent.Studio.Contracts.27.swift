public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Providers {
    public struct Models: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1.Providers {
    public var models: Algolia.Agent.Studio.Path.V1.Providers.Models { .init(contract: contract) }
}

extension Algolia.Agent.Studio.Path.V1.Providers.Models {
    public func get() async throws(Algolia.Agent.Studio.Failure) -> [String: [String]] { try await self.contract.v1.providers.models.get() }
}
