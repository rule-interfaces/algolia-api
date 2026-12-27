public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1 {
    public struct Configuration: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public var configuration: Algolia.Agent.Studio.Path.V1.Configuration { .init(contract: contract) }
}

extension Algolia.Agent.Studio.Path.V1.Configuration {
    public func get() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ApplicationConfigResponse { try await self.contract.v1.configuration.get() }

    public func update(maxRetentionDays: Int64? = nil) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ApplicationConfigResponse {
        try await self.contract.v1.configuration.update(AlgoliaAgentStudioContracts.API.V1.Configuration.Request.Update(maxRetentionDays: maxRetentionDays))
    }
}
