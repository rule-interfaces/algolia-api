public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Unstable.Context {
    public struct Trim: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1.Unstable.Context {
    public var trim: Algolia.Agent.Studio.Path.V1.Unstable.Context.Trim { .init(contract: contract) }
}

extension Algolia.Agent.Studio.Path.V1.Unstable.Context.Trim {
    public func create(
        messages: Algolia.Agent.Studio.MessagesUnion,
        keepLastMessages: Int64? = nil,
        maxTokensEstimate: Int64? = nil,
        dropToolParts: Bool? = nil
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ContextResponse {
        try await self.contract.v1.unstable.context.trim.create(
            AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Request.Create(
                messages: messages,
                keepLastMessages: keepLastMessages,
                maxTokensEstimate: maxTokensEstimate,
                dropToolParts: dropToolParts
            )
        )
    }
}
