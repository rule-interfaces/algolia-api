public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1 {
    public struct Authentications: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1 {
    public var authentications: Algolia.Ingestion.Path.V1.Authentications { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Authentications {
    public func list(
        itemsPerPage: Int64? = nil,
        page: Int64? = nil,
        type: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.TypeValue>? = nil,
        platform: Algolia.Ingestion.Joined<Algolia.Ingestion.PlatformWithNoneForm>? = nil,
        sort: AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Sort? = nil,
        order: AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery.Order? = nil
    ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Authentications.Reply.List {
        try await self.contract.v1.authentications.list(
            AlgoliaIngestionContracts.API.V1.Authentications.Request.ListQuery(itemsPerPage: itemsPerPage, page: page, type: type, platform: platform, sort: sort, order: order)
        )
    }

    public func create(
        type: AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.TypeValue,
        name: String,
        input: Algolia.Ingestion.AuthInput,
        platform: AlgoliaIngestionContracts.API.V1.Authentications.Request.Create.Platform? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.AuthenticationCreateResponse {
        try await self.contract.v1.authentications.create(AlgoliaIngestionContracts.API.V1.Authentications.Request.Create(type: type, name: name, input: input, platform: platform))
    }
}
