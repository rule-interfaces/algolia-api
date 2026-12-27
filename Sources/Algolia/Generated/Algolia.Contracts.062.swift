public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Clusters {
    public struct Mapping: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Clusters {
    public var mapping: Algolia.Path.V1.Clusters.Mapping { .init(contract: contract) }
}

extension Algolia.Path.V1.Clusters.Mapping {
    public func list(page: Int64? = nil, hitsPerPage: Int64? = nil) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Clusters.Mapping.Reply.List {
        try await self.contract.v1.clusters.mapping.list(AlgoliaContracts.API.V1.Clusters.Mapping.Request.ListQuery(page: page, hitsPerPage: hitsPerPage)).body
    }

    public func create(
        _ headers: AlgoliaContracts.API.V1.Clusters.Mapping.Request.CreateHeaders,
        _ request: AlgoliaContracts.API.V1.Clusters.Mapping.Request.Create
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Create {
        try await self.contract.v1.clusters.mapping.create(headers, request).body
    }

    public func listReply(
        page: Int64? = nil,
        hitsPerPage: Int64? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.ListHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.List> {
        try await self.contract.v1.clusters.mapping.list(AlgoliaContracts.API.V1.Clusters.Mapping.Request.ListQuery(page: page, hitsPerPage: hitsPerPage))
    }

    public func createReply(
        _ headers: AlgoliaContracts.API.V1.Clusters.Mapping.Request.CreateHeaders,
        _ request: AlgoliaContracts.API.V1.Clusters.Mapping.Request.Create
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.CreateHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Create> {
        try await self.contract.v1.clusters.mapping.create(headers, request)
    }
}
