public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1 {
    public struct Authentication: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let authenticationId: String
    }
}

extension Algolia.Ingestion.Path.V1 {
    public func authentication(_ authenticationId: String) -> Algolia.Ingestion.Path.V1.Authentication { .init(contract: contract, authenticationId: authenticationId) }
}

extension Algolia.Ingestion.Path.V1.Authentication {
    public func get() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Authentication { try await self.contract.v1.authentications.get(authenticationId: self.authenticationId) }

    public func update(name: String? = nil, input: Algolia.Ingestion.AuthInputPartial? = nil) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.AuthenticationUpdateResponse {
        try await self.contract.v1.authentications.update(authenticationId: self.authenticationId, AlgoliaIngestionContracts.API.V1.Authentications.Request.Update(name: name, input: input))
    }

    public func delete() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse { try await self.contract.v1.authentications.delete(authenticationId: self.authenticationId) }
}
