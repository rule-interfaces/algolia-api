public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Clusters {
    public struct User: Sendable {
        package let contract: AlgoliaContracts.API
        package let userId: String
    }
}

extension Algolia.Path.V1.Clusters {
    public func user(_ userId: String) -> Algolia.Path.V1.Clusters.User { .init(contract: contract, userId: userId) }
}

extension Algolia.Path.V1.Clusters.User {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Algolia.Failure) -> Algolia.UserId { try await self.contract.v1.clusters.mapping.get(userId: self.userId).body }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Delete { try await self.contract.v1.clusters.mapping.delete(userId: self.userId).body }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.GetHeaders, Algolia.UserId> {
        try await self.contract.v1.clusters.mapping.get(userId: self.userId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func deleteReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Delete> {
        try await self.contract.v1.clusters.mapping.delete(userId: self.userId)
    }
}
