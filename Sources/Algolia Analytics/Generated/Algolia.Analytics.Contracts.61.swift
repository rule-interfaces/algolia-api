public import Algolia_Analytics_Types

extension Algolia.Analytics.Path.V2 {
    public struct Status: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2 {
    public var status: Algolia.Analytics.Path.V2.Status { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Status {
    public func get(index: String) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Status.Reply.Get {
        try await self.contract.v2.status.get(AlgoliaAnalyticsContracts.API.V2.Status.Request.GetQuery(index: index))
    }
}
