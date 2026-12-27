public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Composition {
    public struct TaskStep: Sendable {
        package let contract: AlgoliaContracts.API
        package let compositionId: String
        package let taskId: Int64
    }
}

extension Algolia.Path.V1.Composition {
    public func task(_ taskId: Int64) -> Algolia.Path.V1.Composition.TaskStep { .init(contract: contract, compositionId: compositionId, taskId: taskId) }
}

extension Algolia.Path.V1.Composition.TaskStep {
    public func get() async throws(Algolia.Failure) -> Algolia.CompositionGetTaskResponse {
        try await self.contract.v1.compositions.task.get(compositionId: self.compositionId, taskId: self.taskId).body
    }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Task.Reply.GetHeaders, Algolia.CompositionGetTaskResponse> {
        try await self.contract.v1.compositions.task.get(compositionId: self.compositionId, taskId: self.taskId)
    }
}
