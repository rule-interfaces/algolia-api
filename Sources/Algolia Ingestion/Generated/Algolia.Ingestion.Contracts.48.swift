public import Algolia_Ingestion_Types
public import JSON

extension Algolia.Ingestion.Path.V1 {
    public struct Transformation: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let transformationId: String
    }
}

extension Algolia.Ingestion.Path.V1 {
    public func transformation(_ transformationId: String) -> Algolia.Ingestion.Path.V1.Transformation { .init(contract: contract, transformationId: transformationId) }
}

extension Algolia.Ingestion.Path.V1.Transformation {
    public func get() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Transformation { try await self.contract.v1.transformations.get(transformationId: self.transformationId) }

    public func replace(
        name: String,
        code: String? = nil,
        type: AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace.TypeValue? = nil,
        input: Algolia.Ingestion.TransformationInput? = nil,
        description: String? = nil,
        authenticationIds: [String]? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TransformationUpdateResponse {
        try await self.contract.v1.transformations.replace(
            transformationId: self.transformationId,
            AlgoliaIngestionContracts.API.V1.Transformations.Request.Replace(name: name, code: code, type: type, input: input, description: description, authenticationIds: authenticationIds)
        )
    }

    public func delete() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse { try await self.contract.v1.transformations.delete(transformationId: self.transformationId) }

    public func `try`(
        sampleRecord: JSON,
        code: String? = nil,
        type: AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID.TypeValue? = nil,
        input: Algolia.Ingestion.TransformationInput? = nil,
        authentications: [Algolia.Ingestion.AuthenticationCreate]? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TransformationTryResponse {
        try await self.contract.v1.transformations.tryTransformationID(
            transformationId: self.transformationId,
            AlgoliaIngestionContracts.API.V1.Transformations.Request.TryTransformationID(sampleRecord: sampleRecord, code: code, type: type, input: input, authentications: authentications)
        )
    }
}
