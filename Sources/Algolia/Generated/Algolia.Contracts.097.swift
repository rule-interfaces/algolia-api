public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Model.Recommend.Rules {
    public struct Search: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let model: String
    }
}

extension Algolia.Path.V1.Model.Recommend.Rules {
    public var search: Algolia.Path.V1.Model.Recommend.Rules.Search { .init(contract: contract, indexName: indexName, model: model) }
}

extension Algolia.Path.V1.Model.Recommend.Rules.Search {
    public func create(
        query: String? = nil,
        context: String? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil,
        enabled: Bool? = nil,
        filters: String? = nil,
        facets: [String]? = nil,
        maxValuesPerFacet: Int64? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.Create {
        try await self.contract.v1.indexes.recommend.rules.search.create(
            indexName: self.indexName,
            model: self.model,
            AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Request.Create(
                query: query,
                context: context,
                page: page,
                hitsPerPage: hitsPerPage,
                enabled: enabled,
                filters: filters,
                facets: facets,
                maxValuesPerFacet: maxValuesPerFacet
            )
        ).body
    }

    public func createReply(
        query: String? = nil,
        context: String? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil,
        enabled: Bool? = nil,
        filters: String? = nil,
        facets: [String]? = nil,
        maxValuesPerFacet: Int64? = nil
    ) async throws(Algolia.Failure)
        -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Reply.Create>
    {
        try await self.contract.v1.indexes.recommend.rules.search.create(
            indexName: self.indexName,
            model: self.model,
            AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search.Request.Create(
                query: query,
                context: context,
                page: page,
                hitsPerPage: hitsPerPage,
                enabled: enabled,
                filters: filters,
                facets: facets,
                maxValuesPerFacet: maxValuesPerFacet
            )
        )
    }
}
