public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Index.Rules {
    public struct Batch: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1.Index.Rules {
    public var batch: Algolia.Path.V1.Index.Rules.Batch { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Path.V1.Index.Rules.Batch {
    public func create(_ query: AlgoliaContracts.API.V1.Indexes.Rules.Batch.Request.CreateQuery, _ request: [Algolia.Rule]) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.indexes.rules.batch.create(indexName: self.indexName, query, request).body
    }

    public func createReply(
        _ query: AlgoliaContracts.API.V1.Indexes.Rules.Batch.Request.CreateQuery,
        _ request: [Algolia.Rule]
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Rules.Batch.Reply.CreateHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.indexes.rules.batch.create(indexName: self.indexName, query, request)
    }
}
