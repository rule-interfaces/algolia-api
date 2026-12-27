public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Conversions {
    public struct PurchaseRate: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Conversions {
    public var purchaseRate: Algolia.Analytics.Path.V2.Conversions.PurchaseRate { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Conversions.PurchaseRate {
    public func get(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Reply.Get {
        try await self.contract.v2.conversions.purchaseRate.get(
            AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)
        ).body
    }

    public func getReply(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure)
        -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Reply.Get>
    {
        try await self.contract.v2.conversions.purchaseRate.get(
            AlgoliaAnalyticsContracts.API.V2.Conversions.PurchaseRate.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)
        )
    }
}
