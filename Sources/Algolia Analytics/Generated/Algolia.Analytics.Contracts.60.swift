public import Algolia_Analytics_Types

extension Algolia.Analytics.Path.V2.Conversions {
    public struct Revenue: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Conversions {
    public var revenue: Algolia.Analytics.Path.V2.Conversions.Revenue { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Conversions.Revenue {
    public func get(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get {
        try await self.contract.v2.conversions.revenue.get(AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags))
    }
}
