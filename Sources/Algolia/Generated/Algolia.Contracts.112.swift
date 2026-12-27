public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Composition {
    public struct Object: Sendable {
        package let contract: AlgoliaContracts.API
        package let compositionId: String
        package let objectId: String
    }
}

extension Algolia.Path.V1.Composition {
    public func object(_ objectId: String) -> Algolia.Path.V1.Composition.Object { .init(contract: contract, compositionId: compositionId, objectId: objectId) }
}

extension Algolia.Path.V1.Composition.Object {
    public func get() async throws(Algolia.Failure) -> Algolia.CompositionRule { try await self.contract.v1.compositions.rules.get(compositionId: self.compositionId, objectId: self.objectId).body }

    public func replace(
        objectId: String,
        consequence: AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace.Consequence,
        conditions: [Algolia.CompositionCondition]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        validity: [Algolia.TimeRange]? = nil,
        tags: [String]? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Compositions.Rules.Reply.Replace {
        try await self.contract.v1.compositions.rules.replace(
            compositionId: self.compositionId,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace(
                objectId: objectId,
                consequence: consequence,
                conditions: conditions,
                description: description,
                enabled: enabled,
                validity: validity,
                tags: tags
            )
        ).body
    }

    public func delete() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Compositions.Rules.Reply.Delete {
        try await self.contract.v1.compositions.rules.delete(compositionId: self.compositionId, objectId: self.objectId).body
    }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Rules.Reply.GetHeaders, Algolia.CompositionRule> {
        try await self.contract.v1.compositions.rules.get(compositionId: self.compositionId, objectId: self.objectId)
    }

    public func replaceReply(
        objectId: String,
        consequence: AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace.Consequence,
        conditions: [Algolia.CompositionCondition]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        validity: [Algolia.TimeRange]? = nil,
        tags: [String]? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Rules.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Compositions.Rules.Reply.Replace> {
        try await self.contract.v1.compositions.rules.replace(
            compositionId: self.compositionId,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace(
                objectId: objectId,
                consequence: consequence,
                conditions: conditions,
                description: description,
                enabled: enabled,
                validity: validity,
                tags: tags
            )
        )
    }

    public func deleteReply() async throws(Algolia.Failure)
        -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Rules.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Compositions.Rules.Reply.Delete>
    {
        try await self.contract.v1.compositions.rules.delete(compositionId: self.compositionId, objectId: self.objectId)
    }
}
