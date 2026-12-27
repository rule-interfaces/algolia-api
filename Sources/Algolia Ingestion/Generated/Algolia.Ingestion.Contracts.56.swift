public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V2.Task {
    public struct Enable: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let taskId: String
    }
}

extension Algolia.Ingestion.Path.V2.Task {
    public var enable: Algolia.Ingestion.Path.V2.Task.Enable { .init(contract: contract, taskId: taskId) }
}

extension Algolia.Ingestion.Path.V2.Task.Enable {
    public func replace() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse { try await self.contract.v2.tasks.enable.replace(taskId: self.taskId) }
}
