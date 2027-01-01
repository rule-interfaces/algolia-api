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
        metrics: [Algolia.Analytics.FieldReference],
        parameters: [Algolia.Analytics.ParameterDefinition],
        index: String? = nil,
        domain: String? = nil,
        groupBy: [Algolia.Analytics.FieldReference]? = nil,
        filters: [Algolia.Analytics.FilterDefinition]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.TimeseriesResponse {
        try await self.contract.v3.patterns.timeseries.create(
            AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.CreateQuery(index: index),
            AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.Create(
                metrics: metrics,
                parameters: parameters,
                domain: domain,
                groupBy: groupBy,
                filters: filters,
                limit: limit,
                offset: offset
            )
        ).body
    }

    public func createReply(
        metrics: [Algolia.Analytics.FieldReference],
        parameters: [Algolia.Analytics.ParameterDefinition],
        index: String? = nil,
        domain: String? = nil,
        groupBy: [Algolia.Analytics.FieldReference]? = nil,
        filters: [Algolia.Analytics.FilterDefinition]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Reply.CreateHeaders, Algolia.Analytics.TimeseriesResponse> {
        try await self.contract.v3.patterns.timeseries.create(
            AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.CreateQuery(index: index),
            AlgoliaAnalyticsContracts.API.V3.Patterns.Timeseries.Request.Create(
                metrics: metrics,
                parameters: parameters,
                domain: domain,
                groupBy: groupBy,
                filters: filters,
                limit: limit,
                offset: offset
            )
        )
    }
}
