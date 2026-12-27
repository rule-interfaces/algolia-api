public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1 {
    public struct Feedback: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public var feedback: Algolia.Agent.Studio.Path.V1.Feedback { .init(contract: contract) }
}

extension Algolia.Agent.Studio.Path.V1.Feedback {
    public func create(
        messageId: String,
        agentId: String,
        vote: Int64,
        tags: [String]? = nil,
        notes: String? = nil
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.FeedbackResponse {
        try await self.contract.v1.feedback.create(AlgoliaAgentStudioContracts.API.V1.Feedback.Request.Create(messageId: messageId, agentId: agentId, vote: vote, tags: tags, notes: notes))
    }

    public func update(
        messageId: String,
        agentId: String,
        vote: Int64? = nil,
        tags: [String]? = nil,
        notes: String? = nil
    ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.FeedbackResponse {
        try await self.contract.v1.feedback.update(AlgoliaAgentStudioContracts.API.V1.Feedback.Request.Update(messageId: messageId, agentId: agentId, vote: vote, tags: tags, notes: notes))
    }
}
