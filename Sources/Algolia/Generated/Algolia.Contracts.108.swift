public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Composition.Rules {
    public struct Batch: Sendable {
        package let contract: AlgoliaContracts.API
        package let compositionId: String
    }
}

extension Algolia.Path.V1.Composition.Rules {
    public var batch: Algolia.Path.V1.Composition.Rules.Batch { .init(contract: contract, compositionId: compositionId) }
}

extension Algolia.Path.V1.Composition.Rules.Batch {
    public func create(
        requests: [AlgoliaContracts.API.V1.Compositions.Rules.Batch.Request.Create.Requests]? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Compositions.Rules.Batch.Reply.Create {
        try await self.contract.v1.compositions.rules.batch.create(compositionId: self.compositionId, AlgoliaContracts.API.V1.Compositions.Rules.Batch.Request.Create(requests: requests)).body
    }

    public func createReply(
        requests: [AlgoliaContracts.API.V1.Compositions.Rules.Batch.Request.Create.Requests]? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Rules.Batch.Reply.CreateHeaders, AlgoliaContracts.API.V1.Compositions.Rules.Batch.Reply.Create> {
        try await self.contract.v1.compositions.rules.batch.create(compositionId: self.compositionId, AlgoliaContracts.API.V1.Compositions.Rules.Batch.Request.Create(requests: requests))
    }
}
