public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Configuration {
    public struct ConversationUsage: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1.Configuration {
    public var conversationUsage: Algolia.Agent.Studio.Path.V1.Configuration.ConversationUsage { .init(contract: contract) }
}

extension Algolia.Agent.Studio.Path.V1.Configuration.ConversationUsage {
    public func get() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ConversationUsageResponse { try await self.contract.v1.configuration.conversationUsage.get() }
}
