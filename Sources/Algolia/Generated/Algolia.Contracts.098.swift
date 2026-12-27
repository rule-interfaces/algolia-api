public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Model.Recommend.Rules {
    public struct Batch: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let model: String
    }
}

extension Algolia.Path.V1.Model.Recommend.Rules {
    public var batch: Algolia.Path.V1.Model.Recommend.Rules.Batch { .init(contract: contract, indexName: indexName, model: model) }
}

extension Algolia.Path.V1.Model.Recommend.Rules.Batch {
    public func create(_ request: [Algolia.RecommendRule]) async throws(Algolia.Failure) -> Algolia.RecommendUpdatedAtResponse {
        try await self.contract.v1.indexes.recommend.rules.batch.create(indexName: self.indexName, model: self.model, request).body
    }

    public func createReply(
        _ request: [Algolia.RecommendRule]
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch.Reply.CreateHeaders, Algolia.RecommendUpdatedAtResponse> {
        try await self.contract.v1.indexes.recommend.rules.batch.create(indexName: self.indexName, model: self.model, request)
    }
}
