public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Clusters.Mapping {
    public struct Batch: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Clusters.Mapping {
    public var batch: Algolia.Path.V1.Clusters.Mapping.Batch { .init(contract: contract) }
}

extension Algolia.Path.V1.Clusters.Mapping.Batch {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(cluster: String, users: [String], xAlgoliaUserId: String) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.Create {
        try await self.contract.v1.clusters.mapping.batch.create(
            AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders(xAlgoliaUserId: xAlgoliaUserId),
            AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.Create(cluster: cluster, users: users)
        ).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createReply(
        cluster: String,
        users: [String],
        xAlgoliaUserId: String
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.CreateHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.Create> {
        try await self.contract.v1.clusters.mapping.batch.create(
            AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders(xAlgoliaUserId: xAlgoliaUserId),
            AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.Create(cluster: cluster, users: users)
        )
    }
}
