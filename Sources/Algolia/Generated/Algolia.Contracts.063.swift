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
    public func create(
        _ headers: AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders,
        _ request: AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.Create
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.Create {
        try await self.contract.v1.clusters.mapping.batch.create(headers, request).body
    }

    public func createReply(
        _ headers: AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders,
        _ request: AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.Create
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.CreateHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.Create> {
        try await self.contract.v1.clusters.mapping.batch.create(headers, request)
    }
}
