public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1.Task {
    public struct Enable: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let taskId: String
    }
}

extension Algolia.Ingestion.Path.V1.Task {
    public var enable: Algolia.Ingestion.Path.V1.Task.Enable { .init(contract: contract, taskId: taskId) }
}

extension Algolia.Ingestion.Path.V1.Task.Enable {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse { try await self.contract.v1.tasks.enable.replace(taskId: self.taskId) }
}
