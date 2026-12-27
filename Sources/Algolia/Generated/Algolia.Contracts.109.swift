public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Composition.Rules {
    public struct Search: Sendable {
        package let contract: AlgoliaContracts.API
        package let compositionId: String
    }
}

extension Algolia.Path.V1.Composition.Rules {
    public var search: Algolia.Path.V1.Composition.Rules.Search { .init(contract: contract, compositionId: compositionId) }
}

extension Algolia.Path.V1.Composition.Rules.Search {
    public func create(
        query: String? = nil,
        anchoring: AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create.Anchoring? = nil,
        context: String? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil,
        enabled: Bool? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.Create {
        try await self.contract.v1.compositions.rules.search.create(
            compositionId: self.compositionId,
            AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create(query: query, anchoring: anchoring, context: context, page: page, hitsPerPage: hitsPerPage, enabled: enabled)
        ).body
    }

    public func createReply(
        query: String? = nil,
        anchoring: AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create.Anchoring? = nil,
        context: String? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil,
        enabled: Bool? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.CreateHeaders, AlgoliaContracts.API.V1.Compositions.Rules.Search.Reply.Create> {
        try await self.contract.v1.compositions.rules.search.create(
            compositionId: self.compositionId,
            AlgoliaContracts.API.V1.Compositions.Rules.Search.Request.Create(query: query, anchoring: anchoring, context: context, page: page, hitsPerPage: hitsPerPage, enabled: enabled)
        )
    }
}
