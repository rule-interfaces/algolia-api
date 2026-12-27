public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1.Run {
    public struct Events: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let runId: String
    }
}

extension Algolia.Ingestion.Path.V1.Run {
    public var events: Algolia.Ingestion.Path.V1.Run.Events { .init(contract: contract, runId: runId) }
}

extension Algolia.Ingestion.Path.V1.Run.Events {
    public func list(
        itemsPerPage: Int64? = nil,
        page: Int64? = nil,
        status: [AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Status]? = nil,
        type: [AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.TypeValue]? = nil,
        sort: AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Sort? = nil,
        order: AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery.Order? = nil,
        startDate: String? = nil,
        endDate: String? = nil
    ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Runs.Events.Reply.List {
        try await self.contract.v1.runs.events.list(
            runId: self.runId,
            AlgoliaIngestionContracts.API.V1.Runs.Events.Request.ListQuery(
                itemsPerPage: itemsPerPage,
                page: page,
                status: status,
                type: type,
                sort: sort,
                order: order,
                startDate: startDate,
                endDate: endDate
            )
        )
    }
}
