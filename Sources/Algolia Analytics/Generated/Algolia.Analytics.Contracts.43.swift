public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Searches {
    public struct NoClicks: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Searches {
    public var noClicks: Algolia.Analytics.Path.V2.Searches.NoClicks { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Searches.NoClicks {
    public func get(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Reply.Get {
        try await self.contract.v2.searches.noClicks.get(
            AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
        ).body
    }

    public func getReply(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Reply.Get> {
        try await self.contract.v2.searches.noClicks.get(
            AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
        )
    }
}
