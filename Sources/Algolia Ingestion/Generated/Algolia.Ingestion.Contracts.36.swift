public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1.Tasks {
    public struct Search: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1.Tasks {
    public var search: Algolia.Ingestion.Path.V1.Tasks.Search { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Tasks.Search {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(taskIds: [String]) async throws(Algolia.Ingestion.Failure) -> [Algolia.Ingestion.TaskV1] {
        try await self.contract.v1.tasks.search.create(AlgoliaIngestionContracts.API.V1.Tasks.Search.Request.Create(taskIds: taskIds))
    }
}
