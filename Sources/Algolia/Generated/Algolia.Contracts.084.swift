public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Index.Synonyms {
    public struct Item: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let objectId: String
    }
}

extension Algolia.Path.V1.Index.Synonyms {
    public func callAsFunction(_ objectId: String) -> Algolia.Path.V1.Index.Synonyms.Item { .init(contract: contract, indexName: indexName, objectId: objectId) }
}

extension Algolia.Path.V1.Index.Synonyms.Item {
    public func get() async throws(Algolia.Failure) -> Algolia.SynonymHit { try await self.contract.v1.indexes.synonyms.get(indexName: self.indexName, objectId: self.objectId).body }

    public func replace(
        objectId: String,
        type: AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace.TypeValue,
        forwardToReplicas: Bool? = nil,
        synonyms: [String]? = nil,
        input: String? = nil,
        word: String? = nil,
        corrections: [String]? = nil,
        placeholder: String? = nil,
        replacements: [String]? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Replace {
        try await self.contract.v1.indexes.synonyms.replace(
            indexName: self.indexName,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Indexes.Synonyms.Request.ReplaceQuery(forwardToReplicas: forwardToReplicas),
            AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace(
                objectId: objectId,
                type: type,
                synonyms: synonyms,
                input: input,
                word: word,
                corrections: corrections,
                placeholder: placeholder,
                replacements: replacements
            )
        ).body
    }

    public func delete(forwardToReplicas: Bool? = nil) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Delete {
        try await self.contract.v1.indexes.synonyms.delete(
            indexName: self.indexName,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Indexes.Synonyms.Request.DeleteQuery(forwardToReplicas: forwardToReplicas)
        ).body
    }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.GetHeaders, Algolia.SynonymHit> {
        try await self.contract.v1.indexes.synonyms.get(indexName: self.indexName, objectId: self.objectId)
    }

    public func replaceReply(
        objectId: String,
        type: AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace.TypeValue,
        forwardToReplicas: Bool? = nil,
        synonyms: [String]? = nil,
        input: String? = nil,
        word: String? = nil,
        corrections: [String]? = nil,
        placeholder: String? = nil,
        replacements: [String]? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Replace> {
        try await self.contract.v1.indexes.synonyms.replace(
            indexName: self.indexName,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Indexes.Synonyms.Request.ReplaceQuery(forwardToReplicas: forwardToReplicas),
            AlgoliaContracts.API.V1.Indexes.Synonyms.Request.Replace(
                objectId: objectId,
                type: type,
                synonyms: synonyms,
                input: input,
                word: word,
                corrections: corrections,
                placeholder: placeholder,
                replacements: replacements
            )
        )
    }

    public func deleteReply(
        forwardToReplicas: Bool? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Indexes.Synonyms.Reply.Delete> {
        try await self.contract.v1.indexes.synonyms.delete(
            indexName: self.indexName,
            objectId: self.objectId,
            AlgoliaContracts.API.V1.Indexes.Synonyms.Request.DeleteQuery(forwardToReplicas: forwardToReplicas)
        )
    }
}
