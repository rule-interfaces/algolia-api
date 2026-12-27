public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Index {
    public struct TaskStep: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let taskId: Int64
    }
}

extension Algolia.Path.V1.Index {
    public func task(_ taskId: Int64) -> Algolia.Path.V1.Index.TaskStep { .init(contract: contract, indexName: indexName, taskId: taskId) }
}

extension Algolia.Path.V1.Index.TaskStep {
    public func get() async throws(Algolia.Failure) -> Algolia.GetTaskResponse { try await self.contract.v1.indexes.task.get(indexName: self.indexName, taskId: self.taskId).body }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameTaskIdHeaders, Algolia.GetTaskResponse> {
        try await self.contract.v1.indexes.task.get(indexName: self.indexName, taskId: self.taskId)
    }
}
