public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1 {
    public struct Index: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let indexName: String
    }
}

extension Algolia.Ingestion.Path.V1 {
    public func index(_ indexName: String) -> Algolia.Ingestion.Path.V1.Index { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Ingestion.Path.V1.Index {
    public func create(
        _ query: AlgoliaIngestionContracts.API.V1.Push.Request.CreateQuery,
        _ request: AlgoliaIngestionContracts.API.V1.Push.Request.Create
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse {
        try await self.contract.v1.push.create(indexName: self.indexName, query, request)
    }
}
