public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Clusters.Mapping {
    public struct Pending: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Clusters.Mapping {
    public var pending: Algolia.Path.V1.Clusters.Mapping.Pending { .init(contract: contract) }
}

extension Algolia.Path.V1.Clusters.Mapping.Pending {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(getClusters: Bool? = nil) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.Get {
        try await self.contract.v1.clusters.mapping.pending.get(AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Request.GetQuery(getClusters: getClusters)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getReply(
        getClusters: Bool? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.GetHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.Get> {
        try await self.contract.v1.clusters.mapping.pending.get(AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Request.GetQuery(getClusters: getClusters))
    }
}
