public import Algolia_Ingestion_Types
public import JSON

extension Algolia.Ingestion.Path.V2 {
    public struct Task: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let taskId: String
    }
}

extension Algolia.Ingestion.Path.V2 {
    public func task(_ taskId: String) -> Algolia.Ingestion.Path.V2.Task { .init(contract: contract, taskId: taskId) }
}

extension Algolia.Ingestion.Path.V2.Task {
    public func get() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Task { try await self.contract.v2.tasks.get(taskId: self.taskId) }

    public func replace(
        destinationId: String,
        action: AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.Action,
        subscriptionAction: AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.SubscriptionAction? = nil,
        cron: String? = nil,
        enabled: Bool? = nil,
        failureThreshold: Int64? = nil,
        input: Algolia.Ingestion.TaskInput? = nil,
        cursor: String? = nil,
        notifications: Algolia.Ingestion.Notifications? = nil,
        policies: Algolia.Ingestion.Policies? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse {
        try await self.contract.v2.tasks.replace(
            taskId: self.taskId,
            AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace(
                destinationId: destinationId,
                action: action,
                subscriptionAction: subscriptionAction,
                cron: cron,
                enabled: enabled,
                failureThreshold: failureThreshold,
                input: input,
                cursor: cursor,
                notifications: notifications,
                policies: policies
            )
        )
    }

    public func update(
        destinationId: String? = nil,
        cron: String? = nil,
        input: Algolia.Ingestion.TaskInput? = nil,
        enabled: Bool? = nil,
        subscriptionAction: AlgoliaIngestionContracts.API.V2.Tasks.Request.Update.SubscriptionAction? = nil,
        failureThreshold: Int64? = nil,
        notifications: Algolia.Ingestion.Notifications? = nil,
        policies: Algolia.Ingestion.Policies? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse {
        try await self.contract.v2.tasks.update(
            taskId: self.taskId,
            AlgoliaIngestionContracts.API.V2.Tasks.Request.Update(
                destinationId: destinationId,
                cron: cron,
                input: input,
                enabled: enabled,
                subscriptionAction: subscriptionAction,
                failureThreshold: failureThreshold,
                notifications: notifications,
                policies: policies
            )
        )
    }

    public func delete() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse { try await self.contract.v2.tasks.delete(taskId: self.taskId) }

    public func run(runMetadata: JSON? = nil) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.RunResponse {
        try await self.contract.v2.tasks.run(taskId: self.taskId, AlgoliaIngestionContracts.API.V2.Tasks.Request.Run(runMetadata: runMetadata))
    }

    public func push(
        action: AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.Action,
        records: [AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.Records],
        watch: Bool? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse {
        try await self.contract.v2.tasks.push(
            taskId: self.taskId,
            AlgoliaIngestionContracts.API.V2.Tasks.Request.PushQuery(watch: watch),
            AlgoliaIngestionContracts.API.V2.Tasks.Request.Push(action: action, records: records)
        )
    }
}
