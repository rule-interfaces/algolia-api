public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Model.Recommend {
    public struct Object: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let model: String
        package let objectId: String
    }
}

extension Algolia.Path.V1.Model.Recommend {
    public func object(_ objectId: String) -> Algolia.Path.V1.Model.Recommend.Object { .init(contract: contract, indexName: indexName, model: model, objectId: objectId) }
}

extension Algolia.Path.V1.Model.Recommend.Object {
    public func get() async throws(Algolia.Failure) -> Algolia.RecommendRule {
        try await self.contract.v1.indexes.recommend.rules.get(indexName: self.indexName, model: self.model, objectId: self.objectId).body
    }

    public func delete() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.Delete {
        try await self.contract.v1.indexes.recommend.rules.delete(indexName: self.indexName, model: self.model, objectId: self.objectId).body
    }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.GetHeaders, Algolia.RecommendRule> {
        try await self.contract.v1.indexes.recommend.rules.get(indexName: self.indexName, model: self.model, objectId: self.objectId)
    }

    public func deleteReply() async throws(Algolia.Failure)
        -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.Delete>
    {
        try await self.contract.v1.indexes.recommend.rules.delete(indexName: self.indexName, model: self.model, objectId: self.objectId)
    }
}
