public import Algolia_Ingestion_Types
public import JSON

extension Algolia.Ingestion.Path.V1.Transformations {
    public struct Try: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1.Transformations {
    public var `try`: Algolia.Ingestion.Path.V1.Transformations.Try { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Transformations.Try {
    public func create(
        sampleRecord: JSON,
        code: String? = nil,
        type: AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create.TypeValue? = nil,
        input: Algolia.Ingestion.TransformationInput? = nil,
        authentications: [Algolia.Ingestion.AuthenticationCreate]? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TransformationTryResponse {
        try await self.contract.v1.transformations.`try`.create(
            AlgoliaIngestionContracts.API.V1.Transformations.Try.Request.Create(sampleRecord: sampleRecord, code: code, type: type, input: input, authentications: authentications)
        )
    }
}
