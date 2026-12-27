public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Indexes.All {
    public struct Queries: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Indexes.All {
    public var queries: Algolia.Path.V1.Indexes.All.Queries { .init(contract: contract) }
}

extension Algolia.Path.V1.Indexes.All.Queries {
    public func create(
        requests: [Algolia.SearchQuery],
        strategy: AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create.Strategy? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.Create {
        try await self.contract.v1.indexes.all.queries.create(AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create(requests: requests, strategy: strategy)).body
    }

    public func createReply(
        requests: [Algolia.SearchQuery],
        strategy: AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create.Strategy? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.Create> {
        try await self.contract.v1.indexes.all.queries.create(AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create(requests: requests, strategy: strategy))
    }
}
