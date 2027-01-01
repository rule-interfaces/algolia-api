public import Algolia_Ingestion_Types
public import Form

extension Algolia.Ingestion.Path.V1 {
    public struct Tasks: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1 {
    public var tasks: Algolia.Ingestion.Path.V1.Tasks { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Tasks {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        itemsPerPage: Int64? = nil,
        page: Int64? = nil,
        action: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Action>? = nil,
        enabled: Bool? = nil,
        sourceId: Algolia.Ingestion.Joined<String>? = nil,
        destinationId: Algolia.Ingestion.Joined<String>? = nil,
        triggerType: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.TriggerType>? = nil,
        sort: AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Sort? = nil,
        order: AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Order? = nil
    ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Tasks.Reply.List {
        try await self.contract.v1.tasks.list(
            AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery(
                itemsPerPage: itemsPerPage,
                page: page,
                action: action,
                enabled: enabled,
                sourceId: sourceId,
                destinationId: destinationId,
                triggerType: triggerType,
                sort: sort,
                order: order
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        sourceId: String,
        destinationId: String,
        trigger: Algolia.Ingestion.TaskCreateTrigger,
        action: AlgoliaIngestionContracts.API.V1.Tasks.Request.Create.Action,
        enabled: Bool? = nil,
        failureThreshold: Int64? = nil,
        input: Algolia.Ingestion.TaskInput? = nil,
        cursor: String? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskCreateResponse {
        try await self.contract.v1.tasks.create(
            AlgoliaIngestionContracts.API.V1.Tasks.Request.Create(
                sourceId: sourceId,
                destinationId: destinationId,
                trigger: trigger,
                action: action,
                enabled: enabled,
                failureThreshold: failureThreshold,
                input: input,
                cursor: cursor
            )
        )
    }
}
