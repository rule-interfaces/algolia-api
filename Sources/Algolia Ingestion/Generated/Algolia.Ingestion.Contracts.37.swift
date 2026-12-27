public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1 {
    public struct Transformations: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1 {
    public var transformations: Algolia.Ingestion.Path.V1.Transformations { .init(contract: contract) }
}

extension Algolia.Ingestion.Path.V1.Transformations {
    public func list(
        itemsPerPage: Int64? = nil,
        page: Int64? = nil,
        sort: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Sort? = nil,
        order: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.Order? = nil,
        type: AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery.TypeValue? = nil
    ) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Transformations.Reply.List {
        try await self.contract.v1.transformations.list(
            AlgoliaIngestionContracts.API.V1.Transformations.Request.ListQuery(itemsPerPage: itemsPerPage, page: page, sort: sort, order: order, type: type)
        )
    }

    public func create(
        name: String,
        code: String? = nil,
        type: AlgoliaIngestionContracts.API.V1.Transformations.Request.Create.TypeValue? = nil,
        input: Algolia.Ingestion.TransformationInput? = nil,
        description: String? = nil,
        authenticationIds: [String]? = nil
    ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TransformationCreateResponse {
        try await self.contract.v1.transformations.create(
            AlgoliaIngestionContracts.API.V1.Transformations.Request.Create(name: name, code: code, type: type, input: input, description: description, authenticationIds: authenticationIds)
        )
    }
}
