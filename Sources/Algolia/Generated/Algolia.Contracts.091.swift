public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Index {
    public struct Facet: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let facetName: String
    }
}

extension Algolia.Path.V1.Index {
    public func facet(_ facetName: String) -> Algolia.Path.V1.Index.Facet { .init(contract: contract, indexName: indexName, facetName: facetName) }
}

extension Algolia.Path.V1.Index.Facet {
    public func query(params: String? = nil, facetQuery: String? = nil, maxFacetHits: Int64? = nil) async throws(Algolia.Failure) -> Algolia.SearchForFacetValuesResponse {
        try await self.contract.v1.indexes.facets.query(
            indexName: self.indexName,
            facetName: self.facetName,
            AlgoliaContracts.API.V1.Indexes.Facets.Request.Query(params: params, facetQuery: facetQuery, maxFacetHits: maxFacetHits)
        ).body
    }

    public func queryReply(
        params: String? = nil,
        facetQuery: String? = nil,
        maxFacetHits: Int64? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Facets.Reply.QueryHeaders, Algolia.SearchForFacetValuesResponse> {
        try await self.contract.v1.indexes.facets.query(
            indexName: self.indexName,
            facetName: self.facetName,
            AlgoliaContracts.API.V1.Indexes.Facets.Request.Query(params: params, facetQuery: facetQuery, maxFacetHits: maxFacetHits)
        )
    }
}
