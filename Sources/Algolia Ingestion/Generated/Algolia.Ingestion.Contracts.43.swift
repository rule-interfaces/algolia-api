public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1 {
    public struct Destination: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let destinationId: String
    }
}

extension Algolia.Ingestion.Path.V1 {
    public func destination(_ destinationId: String) -> Algolia.Ingestion.Path.V1.Destination { .init(contract: contract, destinationId: destinationId) }
}

extension Algolia.Ingestion.Path.V1.Destination {
    public func get() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Destination { try await self.contract.v1.destinations.get(destinationId: self.destinationId) }

    public func update(
        name: String? = nil,
        input: Algolia.Ingestion.DestinationUpdateInput? = nil,
        authenticationId: String? = nil,
        transformationIds: [String]? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DestinationUpdateResponse {
        try await self.contract.v1.destinations.update(
            destinationId: self.destinationId,
            AlgoliaIngestionContracts.API.V1.Destinations.Request.Update(name: name, input: input, authenticationId: authenticationId, transformationIds: transformationIds)
        )
    }

    public func delete() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse { try await self.contract.v1.destinations.delete(destinationId: self.destinationId) }
}
