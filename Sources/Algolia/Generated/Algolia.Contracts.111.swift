public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Composition {
    public struct Facet: Sendable {
        package let contract: AlgoliaContracts.API
        package let compositionId: String
        package let facetName: String
    }
}

extension Algolia.Path.V1.Composition {
    public func facet(_ facetName: String) -> Algolia.Path.V1.Composition.Facet { .init(contract: contract, compositionId: compositionId, facetName: facetName) }
}

extension Algolia.Path.V1.Composition.Facet {
    public func query(params: AlgoliaContracts.API.V1.Compositions.Facets.Request.Query.Params? = nil) async throws(Algolia.Failure) -> Algolia.CompositionSearchForFacetValuesResponse {
        try await self.contract.v1.compositions.facets.query(
            compositionId: self.compositionId,
            facetName: self.facetName,
            AlgoliaContracts.API.V1.Compositions.Facets.Request.Query(params: params)
        ).body
    }

    public func queryReply(
        params: AlgoliaContracts.API.V1.Compositions.Facets.Request.Query.Params? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Facets.Reply.QueryHeaders, Algolia.CompositionSearchForFacetValuesResponse> {
        try await self.contract.v1.compositions.facets.query(compositionId: self.compositionId, facetName: self.facetName, AlgoliaContracts.API.V1.Compositions.Facets.Request.Query(params: params))
    }
}
