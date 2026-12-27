public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1.Authentications {
    public struct Search: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1.Authentications {
    public var search: Algolia.Ingestion.Path.V1.Authentications.Search { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Authentications.Search {
    public func create(authenticationIds: [String]) async throws(Algolia.Ingestion.Failure) -> [Algolia.Ingestion.Authentication] {
        try await self.contract.v1.authentications.search.create(AlgoliaIngestionContracts.API.V1.Authentications.Search.Request.Create(authenticationIds: authenticationIds))
    }
}
