public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V2.Task {
    public struct Disable: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let taskId: String
    }
}

extension Algolia.Ingestion.Path.V2.Task {
    public var disable: Algolia.Ingestion.Path.V2.Task.Disable { .init(contract: contract, taskId: taskId) }
}

extension Algolia.Ingestion.Path.V2.Task.Disable {
    public func replace() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse { try await self.contract.v2.tasks.disable.replace(taskId: self.taskId) }
}
