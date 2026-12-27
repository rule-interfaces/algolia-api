public import Algolia_Ingestion_Types
public import Form

extension Algolia.Ingestion.Path.V2 {
    public struct Tasks: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V2 {
    public var tasks: Algolia.Ingestion.Path.V2.Tasks { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V2.Tasks {
    public func list(
        itemsPerPage: Int64? = nil,
        page: Int64? = nil,
        action: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Action>? = nil,
        enabled: Bool? = nil,
        sourceId: Algolia.Ingestion.Joined<String>? = nil,
        sourceType: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.SourceType>? = nil,
        destinationId: Algolia.Ingestion.Joined<String>? = nil,
        triggerType: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.TriggerType>? = nil,
        withEmailNotifications: Bool? = nil,
        sort: AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Sort? = nil,
        order: AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Order? = nil
    ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V2.Tasks.Reply.List {
        try await self.contract.v2.tasks.list(
            AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery(
                itemsPerPage: itemsPerPage,
                page: page,
                action: action,
                enabled: enabled,
                sourceId: sourceId,
                sourceType: sourceType,
                destinationId: destinationId,
                triggerType: triggerType,
                withEmailNotifications: withEmailNotifications,
                sort: sort,
                order: order
            )
        )
    }

    public func create(
        sourceId: String,
        destinationId: String,
        action: AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.Action,
        subscriptionAction: AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.SubscriptionAction? = nil,
        cron: String? = nil,
        enabled: Bool? = nil,
        failureThreshold: Int64? = nil,
        input: Algolia.Ingestion.TaskInput? = nil,
        cursor: String? = nil,
        notifications: Algolia.Ingestion.Notifications? = nil,
        policies: Algolia.Ingestion.Policies? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskCreateResponse {
        try await self.contract.v2.tasks.create(
            AlgoliaIngestionContracts.API.V2.Tasks.Request.Create(
                sourceId: sourceId,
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
}
