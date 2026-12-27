public import Algolia_Ingestion_Types
public import Form

extension Algolia.Ingestion.Path.V1 {
    public struct Destinations: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1 {
    public var destinations: Algolia.Ingestion.Path.V1.Destinations { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Destinations {
    public func list(
        itemsPerPage: Int64? = nil,
        page: Int64? = nil,
        type: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.TypeValue>? = nil,
        authenticationId: Algolia.Ingestion.Joined<String>? = nil,
        transformationId: String? = nil,
        sort: AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Sort? = nil,
        order: AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery.Order? = nil
    ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Destinations.Reply.List {
        try await self.contract.v1.destinations.list(
            AlgoliaIngestionContracts.API.V1.Destinations.Request.ListQuery(
                itemsPerPage: itemsPerPage,
                page: page,
                type: type,
                authenticationId: authenticationId,
                transformationId: transformationId,
                sort: sort,
                order: order
            )
        )
    }

    public func create(
        type: AlgoliaIngestionContracts.API.V1.Destinations.Request.Create.TypeValue,
        name: String,
        input: Algolia.Ingestion.DestinationInput,
        authenticationId: String? = nil,
        transformationIds: [String]? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DestinationCreateResponse {
        try await self.contract.v1.destinations.create(
            AlgoliaIngestionContracts.API.V1.Destinations.Request.Create(type: type, name: name, input: input, authenticationId: authenticationId, transformationIds: transformationIds)
        )
    }
}
