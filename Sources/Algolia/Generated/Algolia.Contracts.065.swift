public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Clusters.Mapping {
    public struct Search: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Clusters.Mapping {
    public var search: Algolia.Path.V1.Clusters.Mapping.Search { .init(contract: contract) }
}

extension Algolia.Path.V1.Clusters.Mapping.Search {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        query: String,
        clusterName: String? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create {
        try await self.contract.v1.clusters.mapping.search.create(
            AlgoliaContracts.API.V1.Clusters.Mapping.Search.Request.Create(query: query, clusterName: clusterName, page: page, hitsPerPage: hitsPerPage)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createReply(
        query: String,
        clusterName: String? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.CreateHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Search.Reply.Create> {
        try await self.contract.v1.clusters.mapping.search.create(
            AlgoliaContracts.API.V1.Clusters.Mapping.Search.Request.Create(query: query, clusterName: clusterName, page: page, hitsPerPage: hitsPerPage)
        )
    }
}
