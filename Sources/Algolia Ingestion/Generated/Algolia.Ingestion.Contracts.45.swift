public import Algolia_Ingestion_Types
public import JSON

extension Algolia.Ingestion.Path.V1 {
    public struct Task: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let taskId: String
    }
}

extension Algolia.Ingestion.Path.V1 {
    public func task(_ taskId: String) -> Algolia.Ingestion.Path.V1.Task { .init(contract: contract, taskId: taskId) }
}

extension Algolia.Ingestion.Path.V1.Task {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskV1 { try await self.contract.v1.tasks.get(taskId: self.taskId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        destinationId: String? = nil,
        trigger: Algolia.Ingestion.TriggerUpdateInput? = nil,
        input: Algolia.Ingestion.TaskInput? = nil,
        enabled: Bool? = nil,
        failureThreshold: Int64? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse {
        try await self.contract.v1.tasks.update(
            taskId: self.taskId,
            AlgoliaIngestionContracts.API.V1.Tasks.Request.Update(destinationId: destinationId, trigger: trigger, input: input, enabled: enabled, failureThreshold: failureThreshold)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse { try await self.contract.v1.tasks.delete(taskId: self.taskId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func run(runMetadata: JSON? = nil) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.RunResponse {
        try await self.contract.v1.tasks.run(taskId: self.taskId, AlgoliaIngestionContracts.API.V1.Tasks.Request.Run(runMetadata: runMetadata))
    }
}
