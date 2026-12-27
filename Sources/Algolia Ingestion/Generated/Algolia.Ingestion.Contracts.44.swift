public import Algolia_Ingestion_Types
public import JSON

extension Algolia.Ingestion.Path.V1 {
    public struct Source: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let sourceId: String
    }
}

extension Algolia.Ingestion.Path.V1 {
    public func source(_ sourceId: String) -> Algolia.Ingestion.Path.V1.Source { .init(contract: contract, sourceId: sourceId) }
}

extension Algolia.Ingestion.Path.V1.Source {
    public func get() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Source { try await self.contract.v1.sources.get(sourceId: self.sourceId) }

    public func update(
        name: String? = nil,
        input: Algolia.Ingestion.SourceUpdateInput? = nil,
        authenticationId: String? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.SourceUpdateResponse {
        try await self.contract.v1.sources.update(sourceId: self.sourceId, AlgoliaIngestionContracts.API.V1.Sources.Request.Update(name: name, input: input, authenticationId: authenticationId))
    }

    public func delete() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse { try await self.contract.v1.sources.delete(sourceId: self.sourceId) }

    public func validate(
        name: String? = nil,
        input: Algolia.Ingestion.SourceUpdateInput? = nil,
        authenticationId: String? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse {
        try await self.contract.v1.sources.validateSourceID(
            sourceId: self.sourceId,
            AlgoliaIngestionContracts.API.V1.Sources.Request.ValidateSourceID(name: name, input: input, authenticationId: authenticationId)
        )
    }

    public func discover() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse { try await self.contract.v1.sources.discover(sourceId: self.sourceId) }

    public func run(
        indexToInclude: [String]? = nil,
        indexToExclude: [String]? = nil,
        entityIds: [String]? = nil,
        entityType: AlgoliaIngestionContracts.API.V1.Sources.Request.Run.EntityType? = nil,
        runMetadata: JSON? = nil
    ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Sources.Reply.Run {
        try await self.contract.v1.sources.run(
            sourceId: self.sourceId,
            AlgoliaIngestionContracts.API.V1.Sources.Request.Run(indexToInclude: indexToInclude, indexToExclude: indexToExclude, entityIds: entityIds, entityType: entityType, runMetadata: runMetadata)
        )
    }
}
