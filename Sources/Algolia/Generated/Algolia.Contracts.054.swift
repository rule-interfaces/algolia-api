public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Indexes.All {
    public struct Objects: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Indexes.All {
    public var objects: Algolia.Path.V1.Indexes.All.Objects { .init(contract: contract) }
}

extension Algolia.Path.V1.Indexes.All.Objects {
    public func create(requests: [AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create.Requests]) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.Create {
        try await self.contract.v1.indexes.all.objects.create(AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create(requests: requests)).body
    }

    public func createReply(
        requests: [AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create.Requests]
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.Create> {
        try await self.contract.v1.indexes.all.objects.create(AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create(requests: requests))
    }
}
