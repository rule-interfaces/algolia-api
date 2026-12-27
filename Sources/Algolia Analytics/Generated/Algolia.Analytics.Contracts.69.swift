public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V3.Patterns {
    public struct Timeseries: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V3.Patterns {
    public var timeseries: Algolia.Analytics.Path.V3.Patterns.Timeseries { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V3.Patterns.Timeseries {
    public func create(
        _ query: AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.CreateQuery,
        _ request: AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.Create
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.TimeseriesResponse {
        try await self.contract.v3.patterns.timeseries.create(query, request).body
    }

    public func createReply(
        _ query: AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.CreateQuery,
        _ request: AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.Create
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Reply.CreateHeaders, Algolia.Analytics.TimeseriesResponse> {
        try await self.contract.v3.patterns.timeseries.create(query, request)
    }
}
