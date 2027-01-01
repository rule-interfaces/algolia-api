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
        action: AlgoliaIngestionContracts.API.V1.Push.Request.Create.Action,
        records: [AlgoliaIngestionContracts.API.V1.Push.Request.Create.Records],
        watch: Bool? = nil,
        referenceIndexName: String? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse {
        try await self.contract.v1.push.create(
            indexName: self.indexName,
            AlgoliaIngestionContracts.API.V1.Push.Request.CreateQuery(watch: watch, referenceIndexName: referenceIndexName),
            AlgoliaIngestionContracts.API.V1.Push.Request.Create(action: action, records: records)
        )
    }
}
