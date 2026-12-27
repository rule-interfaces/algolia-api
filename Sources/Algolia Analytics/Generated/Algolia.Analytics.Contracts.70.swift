public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Algolia.Analytics.Path.V3.Patterns {
    public struct Scalar: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V3.Patterns {
    public var scalar: Algolia.Analytics.Path.V3.Patterns.Scalar { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V3.Patterns.Scalar {
    public func create(
        _ query: AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.CreateQuery,
        _ request: AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.Create
    ) async throws(Algolia.Analytics.Failure) -> JSON {
        try await self.contract.v3.patterns.scalar.create(query, request).body
    }

    public func createReply(
        _ query: AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.CreateQuery,
        _ request: AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.Create
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Reply.CreateHeaders, JSON> {
        try await self.contract.v3.patterns.scalar.create(query, request)
    }
}
