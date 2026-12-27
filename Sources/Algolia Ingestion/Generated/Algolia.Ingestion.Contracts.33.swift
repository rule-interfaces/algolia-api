public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1.Sources {
    public struct Validate: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1.Sources {
    public var validate: Algolia.Ingestion.Path.V1.Sources.Validate { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Sources.Validate {
    public func create(
        type: AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create.TypeValue,
        name: String,
        input: Algolia.Ingestion.SourceInput? = nil,
        authenticationId: String? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse {
        try await self.contract.v1.sources.validate.create(AlgoliaIngestionContracts.API.V1.Sources.Validate.Request.Create(type: type, name: name, input: input, authenticationId: authenticationId))
    }
}
