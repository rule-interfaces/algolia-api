public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1 {
    public struct Runs: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1 {
    public var runs: Algolia.Ingestion.Path.V1.Runs { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Runs {
    public func list(
        itemsPerPage: Int64? = nil,
        page: Int64? = nil,
        status: [AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Status]? = nil,
        type: [AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.TypeValue]? = nil,
        taskId: String? = nil,
        sort: AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Sort? = nil,
        order: AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery.Order? = nil,
        startDate: String? = nil,
        endDate: String? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.RunListResponse {
        try await self.contract.v1.runs.list(
            AlgoliaIngestionContracts.API.V1.Runs.Request.ListQuery(
                itemsPerPage: itemsPerPage,
                page: page,
                status: status,
                type: type,
                taskId: taskId,
                sort: sort,
                order: order,
                startDate: startDate,
                endDate: endDate
            )
        )
    }
}
