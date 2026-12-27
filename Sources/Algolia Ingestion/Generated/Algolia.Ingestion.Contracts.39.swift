public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1.Transformations {
    public struct Search: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1.Transformations {
    public var search: Algolia.Ingestion.Path.V1.Transformations.Search { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Transformations.Search {
    public func create(transformationIds: [String]) async throws(Algolia.Ingestion.Failure) -> [Algolia.Ingestion.Transformation] {
        try await self.contract.v1.transformations.search.create(AlgoliaIngestionContracts.API.V1.Transformations.Search.Request.Create(transformationIds: transformationIds))
    }
}
