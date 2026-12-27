public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Index.Synonyms {
    public struct Clear: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1.Index.Synonyms {
    public var clear: Algolia.Path.V1.Index.Synonyms.Clear { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Path.V1.Index.Synonyms.Clear {
    public func create(forwardToReplicas: Bool? = nil) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.indexes.synonyms.clear.create(
            indexName: self.indexName,
            AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Request.CreateQuery(forwardToReplicas: forwardToReplicas)
        ).body
    }

    public func createReply(
        forwardToReplicas: Bool? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Reply.CreateHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.indexes.synonyms.clear.create(indexName: self.indexName, AlgoliaContracts.API.V1.Indexes.Synonyms.Clear.Request.CreateQuery(forwardToReplicas: forwardToReplicas))
    }
}
