public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Algolia.Path.V1 {
    public struct Object: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let objectId: String
    }
}

extension Algolia.Path.V1 {
    public func object(_ indexName: String, _ objectId: String) -> Algolia.Path.V1.Object { .init(contract: contract, indexName: indexName, objectId: objectId) }
}

extension Algolia.Path.V1.Object {
    public func get(attributesToRetrieve: [String]? = nil) async throws(Algolia.Failure) -> JSON {
        try await self.contract.v1.indexes.get(indexName: self.indexName, objectId: self.objectId, AlgoliaContracts.API.V1.Indexes.Request.GetQuery(attributesToRetrieve: attributesToRetrieve)).body
    }

    public func replace(_ request: JSON) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Reply.Replace {
        try await self.contract.v1.indexes.replace(indexName: self.indexName, objectId: self.objectId, request).body
    }

    public func delete() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectId {
        try await self.contract.v1.indexes.delete(indexName: self.indexName, objectId: self.objectId).body
    }

    public func partial(_ query: AlgoliaContracts.API.V1.Indexes.Request.PartialQuery, _ request: JSON) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Reply.Partial {
        try await self.contract.v1.indexes.partial(indexName: self.indexName, objectId: self.objectId, query, request).body
    }

    public func getReply(attributesToRetrieve: [String]? = nil) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.GetHeaders, JSON> {
        try await self.contract.v1.indexes.get(indexName: self.indexName, objectId: self.objectId, AlgoliaContracts.API.V1.Indexes.Request.GetQuery(attributesToRetrieve: attributesToRetrieve))
    }

    public func replaceReply(_ request: JSON) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Indexes.Reply.Replace> {
        try await self.contract.v1.indexes.replace(indexName: self.indexName, objectId: self.objectId, request)
    }

    public func deleteReply() async throws(Algolia.Failure)
        -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectIdHeaders, AlgoliaContracts.API.V1.Indexes.Reply.DeleteIndexNameObjectId>
    {
        try await self.contract.v1.indexes.delete(indexName: self.indexName, objectId: self.objectId)
    }

    public func partialReply(
        _ query: AlgoliaContracts.API.V1.Indexes.Request.PartialQuery,
        _ request: JSON
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.PartialHeaders, AlgoliaContracts.API.V1.Indexes.Reply.Partial> {
        try await self.contract.v1.indexes.partial(indexName: self.indexName, objectId: self.objectId, query, request)
    }
}
