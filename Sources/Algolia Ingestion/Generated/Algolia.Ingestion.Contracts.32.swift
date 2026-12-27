public import Algolia_Ingestion_Types
public import Form

extension Algolia.Ingestion.Path.V1 {
    public struct Sources: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1 {
    public var sources: Algolia.Ingestion.Path.V1.Sources { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Sources {
    public func list(
        itemsPerPage: Int64? = nil,
        page: Int64? = nil,
        type: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.TypeValue>? = nil,
        authenticationId: Algolia.Ingestion.Joined<String>? = nil,
        sort: AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Sort? = nil,
        order: AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery.Order? = nil
    ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Sources.Reply.List {
        try await self.contract.v1.sources.list(
            AlgoliaIngestionContracts.API.V1.Sources.Request.ListQuery(itemsPerPage: itemsPerPage, page: page, type: type, authenticationId: authenticationId, sort: sort, order: order)
        )
    }

    public func create(
        type: AlgoliaIngestionContracts.API.V1.Sources.Request.Create.TypeValue,
        name: String,
        input: Algolia.Ingestion.SourceInput? = nil,
        authenticationId: String? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.SourceCreateResponse {
        try await self.contract.v1.sources.create(AlgoliaIngestionContracts.API.V1.Sources.Request.Create(type: type, name: name, input: input, authenticationId: authenticationId))
    }
}
