public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Index.Rules {
    public struct Item: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let objectId: String
    }
}

extension Algolia.Path.V1.Index.Rules {
    public func callAsFunction(_ objectId: String) -> Algolia.Path.V1.Index.Rules.Item { .init(contract: contract, indexName: indexName, objectId: objectId) }
}

extension Algolia.Path.V1.Index.Rules.Item {
    public func get() async throws(Algolia.Failure) -> Algolia.Rule { try await self.contract.v1.indexes.rules.get(indexName: self.indexName, objectId: self.objectId).body }

    public func replace(
        objectId: String,
        consequence: Algolia.Consequence,
        forwardToReplicas: Bool? = nil,
        conditions: [Algolia.Condition]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        validity: [Algolia.TimeRange]? = nil,
        tags: [String]? = nil,
        scope: String? = nil,
        condition: Algolia.Condition? = nil
    ) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.indexes.rules.replace(
            indexName: self.indexName,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Indexes.Rules.Request.ReplaceQuery(forwardToReplicas: forwardToReplicas),
            AlgoliaContracts.API.V1.Indexes.Rules.Request.Replace(
                objectId: objectId,
                consequence: consequence,
                conditions: conditions,
                description: description,
                enabled: enabled,
                validity: validity,
                tags: tags,
                scope: scope,
                condition: condition
            )
        ).body
    }

    public func delete(forwardToReplicas: Bool? = nil) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.indexes.rules.delete(
            indexName: self.indexName,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Indexes.Rules.Request.DeleteQuery(forwardToReplicas: forwardToReplicas)
        ).body
    }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Rules.Reply.GetHeaders, Algolia.Rule> {
        try await self.contract.v1.indexes.rules.get(indexName: self.indexName, objectId: self.objectId)
    }

    public func replaceReply(
        objectId: String,
        consequence: Algolia.Consequence,
        forwardToReplicas: Bool? = nil,
        conditions: [Algolia.Condition]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        validity: [Algolia.TimeRange]? = nil,
        tags: [String]? = nil,
        scope: String? = nil,
        condition: Algolia.Condition? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Rules.Reply.ReplaceHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.indexes.rules.replace(
            indexName: self.indexName,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Indexes.Rules.Request.ReplaceQuery(forwardToReplicas: forwardToReplicas),
            AlgoliaContracts.API.V1.Indexes.Rules.Request.Replace(
                objectId: objectId,
                consequence: consequence,
                conditions: conditions,
                description: description,
                enabled: enabled,
                validity: validity,
                tags: tags,
                scope: scope,
                condition: condition
            )
        )
    }

    public func deleteReply(forwardToReplicas: Bool? = nil) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Rules.Reply.DeleteHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.indexes.rules.delete(
            indexName: self.indexName,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Indexes.Rules.Request.DeleteQuery(forwardToReplicas: forwardToReplicas)
        )
    }
}
