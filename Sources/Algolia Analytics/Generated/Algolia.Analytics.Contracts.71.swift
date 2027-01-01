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
        metrics: [Algolia.Analytics.FieldReference],
        parameters: [Algolia.Analytics.ParameterDefinition],
        index: String? = nil,
        domain: String? = nil,
        groupBy: [Algolia.Analytics.FieldReference]? = nil,
        filters: [Algolia.Analytics.FilterDefinition]? = nil,
        orderBy: [Algolia.Analytics.OrderDefinition]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.TableResponse {
        try await self.contract.v3.patterns.table.create(
            AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.CreateQuery(index: index),
            AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.Create(
                metrics: metrics,
                parameters: parameters,
                domain: domain,
                groupBy: groupBy,
                filters: filters,
                orderBy: orderBy,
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
        orderBy: [Algolia.Analytics.OrderDefinition]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply.CreateHeaders, Algolia.Analytics.TableResponse> {
        try await self.contract.v3.patterns.table.create(
            AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.CreateQuery(index: index),
            AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.Create(
                metrics: metrics,
                parameters: parameters,
                domain: domain,
                groupBy: groupBy,
                filters: filters,
                orderBy: orderBy,
                limit: limit,
                offset: offset
            )
        )
    }
}
