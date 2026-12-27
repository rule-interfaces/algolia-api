public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Index.Synonyms {
    public struct Search: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1.Index.Synonyms {
    public var search: Algolia.Path.V1.Index.Synonyms.Search { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Path.V1.Index.Synonyms.Search {
    public func create(
        query: String? = nil,
        type: AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create.TypeValue? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil
    ) async throws(Algolia.Failure) -> Algolia.SearchSynonymsResponse {
        try await self.contract.v1.indexes.synonyms.search.create(
            indexName: self.indexName,
            AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create(query: query, type: type, page: page, hitsPerPage: hitsPerPage)
        ).body
    }

    public func createReply(
        query: String? = nil,
        type: AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create.TypeValue? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Reply.CreateHeaders, Algolia.SearchSynonymsResponse> {
        try await self.contract.v1.indexes.synonyms.search.create(
            indexName: self.indexName,
            AlgoliaContracts.API.V1.Indexes.Synonyms.Search.Request.Create(query: query, type: type, page: page, hitsPerPage: hitsPerPage)
        )
    }
}
