public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1 {
    public struct Composition: Sendable {
        package let contract: AlgoliaContracts.API
        package let compositionId: String
    }
}

extension Algolia.Path.V1 {
    public func composition(_ compositionId: String) -> Algolia.Path.V1.Composition { .init(contract: contract, compositionId: compositionId) }
}

extension Algolia.Path.V1.Composition {
    public func run(
        params: Algolia.CompositionParams? = nil,
        feedsOrder: [String]? = nil,
        externalProvider: Algolia.ExternalProvider? = nil,
        feeds: [String: AlgoliaContracts.API.V1.Compositions.Request.Run.Feeds]? = nil
    ) async throws(Algolia.Failure) -> Algolia.CompositionSearchResponse {
        try await self.contract.v1.compositions.run(
            compositionId: self.compositionId,
            AlgoliaContracts.API.V1.Compositions.Request.Run(params: params, feedsOrder: feedsOrder, externalProvider: externalProvider, feeds: feeds)
        ).body
    }

    public func get() async throws(Algolia.Failure) -> Algolia.Composition { try await self.contract.v1.compositions.get(compositionId: self.compositionId).body }

    public func replace(
        objectId: String,
        name: String,
        behavior: Algolia.CompositionBehavior,
        description: String? = nil,
        sortingStrategy: [String: String]? = nil,
        metadata: Algolia.CompositionMetadata? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Compositions.Reply.Replace {
        try await self.contract.v1.compositions.replace(
            compositionId: self.compositionId,
            AlgoliaContracts.API.V1.Compositions.Request.Replace(objectId: objectId, name: name, behavior: behavior, description: description, sortingStrategy: sortingStrategy, metadata: metadata)
        ).body
    }

    public func delete() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Compositions.Reply.Delete { try await self.contract.v1.compositions.delete(compositionId: self.compositionId).body }

    public func sortingStrategy(_ request: [String: String]) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategy {
        try await self.contract.v1.compositions.sortingStrategy(compositionId: self.compositionId, request).body
    }

    public func runReply(
        params: Algolia.CompositionParams? = nil,
        feedsOrder: [String]? = nil,
        externalProvider: Algolia.ExternalProvider? = nil,
        feeds: [String: AlgoliaContracts.API.V1.Compositions.Request.Run.Feeds]? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.RunHeaders, Algolia.CompositionSearchResponse> {
        try await self.contract.v1.compositions.run(
            compositionId: self.compositionId,
            AlgoliaContracts.API.V1.Compositions.Request.Run(params: params, feedsOrder: feedsOrder, externalProvider: externalProvider, feeds: feeds)
        )
    }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.GetHeaders, Algolia.Composition> {
        try await self.contract.v1.compositions.get(compositionId: self.compositionId)
    }

    public func replaceReply(
        objectId: String,
        name: String,
        behavior: Algolia.CompositionBehavior,
        description: String? = nil,
        sortingStrategy: [String: String]? = nil,
        metadata: Algolia.CompositionMetadata? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Compositions.Reply.Replace> {
        try await self.contract.v1.compositions.replace(
            compositionId: self.compositionId,
            AlgoliaContracts.API.V1.Compositions.Request.Replace(objectId: objectId, name: name, behavior: behavior, description: description, sortingStrategy: sortingStrategy, metadata: metadata)
        )
    }

    public func deleteReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Compositions.Reply.Delete> {
        try await self.contract.v1.compositions.delete(compositionId: self.compositionId)
    }

    public func sortingStrategyReply(
        _ request: [String: String]
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategyHeaders, AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategy> {
        try await self.contract.v1.compositions.sortingStrategy(compositionId: self.compositionId, request)
    }
}
