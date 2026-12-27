public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Index.Synonyms {
    public struct Batch: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1.Index.Synonyms {
    public var batch: Algolia.Path.V1.Index.Synonyms.Batch { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Path.V1.Index.Synonyms.Batch {
    public func create(_ query: AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Request.CreateQuery, _ request: [Algolia.SynonymHit]) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.indexes.synonyms.batch.create(indexName: self.indexName, query, request).body
    }

    public func createReply(
        _ query: AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Request.CreateQuery,
        _ request: [Algolia.SynonymHit]
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Batch.Reply.CreateHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.indexes.synonyms.batch.create(indexName: self.indexName, query, request)
    }
}
