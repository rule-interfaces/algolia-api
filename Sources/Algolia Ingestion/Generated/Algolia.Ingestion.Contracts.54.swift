public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V2.Tasks {
    public struct Search: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V2.Tasks {
    public var search: Algolia.Ingestion.Path.V2.Tasks.Search { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V2.Tasks.Search {
    public func create(taskIds: [String]) async throws(Algolia.Ingestion.Failure) -> [Algolia.Ingestion.Task] {
        try await self.contract.v2.tasks.search.create(AlgoliaIngestionContracts.API.V2.Tasks.Search.Request.Create(taskIds: taskIds))
    }
}
