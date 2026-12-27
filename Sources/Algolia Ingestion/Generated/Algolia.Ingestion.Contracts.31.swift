public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1.Destinations {
    public struct Search: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1.Destinations {
    public var search: Algolia.Ingestion.Path.V1.Destinations.Search { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Destinations.Search {
    public func create(destinationIds: [String]) async throws(Algolia.Ingestion.Failure) -> [Algolia.Ingestion.Destination] {
        try await self.contract.v1.destinations.search.create(AlgoliaIngestionContracts.API.V1.Destinations.Search.Request.Create(destinationIds: destinationIds))
    }
}
