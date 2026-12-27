public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2 {
    public struct Searches: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2 {
    public var searches: Algolia.Analytics.Path.V2.Searches { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Searches {
    public func get(
        index: String,
        clickAnalytics: Bool? = nil,
        revenueAnalytics: Bool? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        orderBy: AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.OrderBy? = nil,
        direction: AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.Direction? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.GetTopSearchesResponse {
        try await self.contract.v2.searches.get(
            AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery(
                index: index,
                clickAnalytics: clickAnalytics,
                revenueAnalytics: revenueAnalytics,
                startDate: startDate,
                endDate: endDate,
                orderBy: orderBy,
                direction: direction,
                limit: limit,
                offset: offset,
                tags: tags
            )
        ).body
    }

    public func getReply(
        index: String,
        clickAnalytics: Bool? = nil,
        revenueAnalytics: Bool? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        orderBy: AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.OrderBy? = nil,
        direction: AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.Direction? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Searches.Reply.GetHeaders, Algolia.Analytics.GetTopSearchesResponse> {
        try await self.contract.v2.searches.get(
            AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery(
                index: index,
                clickAnalytics: clickAnalytics,
                revenueAnalytics: revenueAnalytics,
                startDate: startDate,
                endDate: endDate,
                orderBy: orderBy,
                direction: direction,
                limit: limit,
                offset: offset,
                tags: tags
            )
        )
    }
}
