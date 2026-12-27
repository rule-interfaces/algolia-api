public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Indexes.All {
    public struct Recommendations: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Indexes.All {
    public var recommendations: Algolia.Path.V1.Indexes.All.Recommendations { .init(contract: contract) }
}

extension Algolia.Path.V1.Indexes.All.Recommendations {
    public func create(requests: [Algolia.RecommendationsRequest]) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.Create {
        try await self.contract.v1.indexes.all.recommendations.create(AlgoliaContracts.API.V1.Indexes.All.Recommendations.Request.Create(requests: requests)).body
    }

    public func createReply(
        requests: [Algolia.RecommendationsRequest]
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.Create> {
        try await self.contract.v1.indexes.all.recommendations.create(AlgoliaContracts.API.V1.Indexes.All.Recommendations.Request.Create(requests: requests))
    }
}
