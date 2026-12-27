public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Conversions {
    public struct AddToCartRate: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Conversions {
    public var addToCartRate: Algolia.Analytics.Path.V2.Conversions.AddToCartRate { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Conversions.AddToCartRate {
    public func get(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Reply.Get {
        try await self.contract.v2.conversions.addToCartRate.get(
            AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)
        ).body
    }

    public func getReply(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure)
        -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Reply.Get>
    {
        try await self.contract.v2.conversions.addToCartRate.get(
            AlgoliaAnalyticsContracts.API.V2.Conversions.AddToCartRate.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)
        )
    }
}
