public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Clusters.Mapping {
    public struct Top: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Clusters.Mapping {
    public var top: Algolia.Path.V1.Clusters.Mapping.Top { .init(contract: contract) }
}

extension Algolia.Path.V1.Clusters.Mapping.Top {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Clusters.Mapping.Top.Reply.Get { try await self.contract.v1.clusters.mapping.top.get().body }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Top.Reply.GetHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Top.Reply.Get> {
        try await self.contract.v1.clusters.mapping.top.get()
    }
}
