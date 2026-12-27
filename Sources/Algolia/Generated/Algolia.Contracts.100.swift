public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Model {
    public struct TaskStep: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let model: String
        package let taskId: Int64
    }
}

extension Algolia.Path.V1.Model {
    public func task(_ taskId: Int64) -> Algolia.Path.V1.Model.TaskStep { .init(contract: contract, indexName: indexName, model: model, taskId: taskId) }
}

extension Algolia.Path.V1.Model.TaskStep {
    public func get() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel {
        try await self.contract.v1.indexes.task.get(indexName: self.indexName, model: self.model, taskId: self.taskId).body
    }

    public func getReply() async throws(Algolia.Failure)
        -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModelHeaders, AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel>
    {
        try await self.contract.v1.indexes.task.get(indexName: self.indexName, model: self.model, taskId: self.taskId)
    }
}
