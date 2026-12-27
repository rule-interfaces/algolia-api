public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2 {
    public struct Hits: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2 {
    public var hits: Algolia.Analytics.Path.V2.Hits { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Hits {
    public func get(
        index: String,
        search: String? = nil,
        clickAnalytics: Bool? = nil,
        revenueAnalytics: Bool? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.GetTopHitsResponse {
        try await self.contract.v2.hits.get(
            AlgoliaAnalyticsContracts.API.V2.Hits.Request.GetQuery(
                index: index,
                search: search,
                clickAnalytics: clickAnalytics,
                revenueAnalytics: revenueAnalytics,
                startDate: startDate,
                endDate: endDate,
                limit: limit,
                offset: offset,
                tags: tags
            )
        ).body
    }

    public func getReply(
        index: String,
        search: String? = nil,
        clickAnalytics: Bool? = nil,
        revenueAnalytics: Bool? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Hits.Reply.GetHeaders, Algolia.Analytics.GetTopHitsResponse> {
        try await self.contract.v2.hits.get(
            AlgoliaAnalyticsContracts.API.V2.Hits.Request.GetQuery(
                index: index,
                search: search,
                clickAnalytics: clickAnalytics,
                revenueAnalytics: revenueAnalytics,
                startDate: startDate,
                endDate: endDate,
                limit: limit,
                offset: offset,
                tags: tags
            )
        )
    }
}
