public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Indexes.All {
    public struct Batch: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Indexes.All {
    public var batch: Algolia.Path.V1.Indexes.All.Batch { .init(contract: contract) }
}

extension Algolia.Path.V1.Indexes.All.Batch {
    public func create(requests: [AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests]) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.Create {
        try await self.contract.v1.indexes.all.batch.create(AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create(requests: requests)).body
    }

    public func createReply(
        requests: [AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests]
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.Create> {
        try await self.contract.v1.indexes.all.batch.create(AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create(requests: requests))
    }
}
