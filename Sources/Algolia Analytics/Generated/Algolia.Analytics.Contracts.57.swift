public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Conversions {
    public struct ConversionRate: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Conversions {
    public var conversionRate: Algolia.Analytics.Path.V2.Conversions.ConversionRate { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Conversions.ConversionRate {
    public func get(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get {
        try await self.contract.v2.conversions.conversionRate.get(
            AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)
        ).body
    }

    public func getReply(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure)
        -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get>
    {
        try await self.contract.v2.conversions.conversionRate.get(
            AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)
        )
    }
}
