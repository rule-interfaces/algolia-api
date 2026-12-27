public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1.Sources {
    public struct Search: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1.Sources {
    public var search: Algolia.Ingestion.Path.V1.Sources.Search { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Sources.Search {
    public func create(sourceIds: [String]) async throws(Algolia.Ingestion.Failure) -> [Algolia.Ingestion.Source] {
        try await self.contract.v1.sources.search.create(AlgoliaIngestionContracts.API.V1.Sources.Search.Request.Create(sourceIds: sourceIds))
    }
}
