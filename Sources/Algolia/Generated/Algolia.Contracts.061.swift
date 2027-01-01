public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1 {
    public struct Clusters: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1 {
    public var clusters: Algolia.Path.V1.Clusters { .init(contract: contract) }
}

extension Algolia.Path.V1.Clusters {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Clusters.Reply.List { try await self.contract.v1.clusters.list().body }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Reply.ListHeaders, AlgoliaContracts.API.V1.Clusters.Reply.List> {
        try await self.contract.v1.clusters.list()
    }
}
