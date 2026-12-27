public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Unstable.Context {
    public struct Compact: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1.Unstable.Context {
    public var compact: Algolia.Agent.Studio.Path.V1.Unstable.Context.Compact { .init(contract: contract) }
}

extension Algolia.Agent.Studio.Path.V1.Unstable.Context.Compact {
    public func create(
        providerId: String,
        model: String,
        messages: Algolia.Agent.Studio.MessagesUnion,
        keepLastMessages: Int64? = nil,
        instructions: String? = nil,
        targetTokensEstimate: Int64? = nil
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ContextResponse {
        try await self.contract.v1.unstable.context.compact.create(
            AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Request.Create(
                providerId: providerId,
                model: model,
                messages: messages,
                keepLastMessages: keepLastMessages,
                instructions: instructions,
                targetTokensEstimate: targetTokensEstimate
            )
        )
    }
}
