public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V3.Patterns {
    public struct Table: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V3.Patterns {
    public var table: Algolia.Analytics.Path.V3.Patterns.Table { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V3.Patterns.Table {
    public func create(
        _ query: AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.CreateQuery,
        _ request: AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.Create
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.TableResponse {
        try await self.contract.v3.patterns.table.create(query, request).body
    }

    public func createReply(
        _ query: AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.CreateQuery,
        _ request: AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.Create
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply.CreateHeaders, Algolia.Analytics.TableResponse> {
        try await self.contract.v3.patterns.table.create(query, request)
    }
}
