public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Clicks {
    public struct AverageClickPosition: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Clicks {
    public var averageClickPosition: Algolia.Analytics.Path.V2.Clicks.AverageClickPosition { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Clicks.AverageClickPosition {
    public func get(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get {
        try await self.contract.v2.clicks.averageClickPosition.get(
            AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)
        ).body
    }

    public func getReply(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure)
        -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get>
    {
        try await self.contract.v2.clicks.averageClickPosition.get(
            AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)
        )
    }
}
