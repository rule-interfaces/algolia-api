public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1 {
    public struct TaskStep: Sendable {
        package let contract: AlgoliaContracts.API
        package let taskId: Int64
    }
}

extension Algolia.Path.V1 {
    public func task(_ taskId: Int64) -> Algolia.Path.V1.TaskStep { .init(contract: contract, taskId: taskId) }
}

extension Algolia.Path.V1.TaskStep {
    public func get() async throws(Algolia.Failure) -> Algolia.GetTaskResponse { try await self.contract.v1.task.get(taskId: self.taskId).body }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Task.Reply.GetHeaders, Algolia.GetTaskResponse> {
        try await self.contract.v1.task.get(taskId: self.taskId)
    }
}
