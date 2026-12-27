public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Searches {
    public struct Count: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Searches {
    public var count: Algolia.Analytics.Path.V2.Searches.Count { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Searches.Count {
    public func get(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Searches.Count.Reply.Get {
        try await self.contract.v2.searches.count.get(AlgoliaAnalyticsContracts.API.V2.Searches.Count.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)).body
    }

    public func getReply(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Searches.Count.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Searches.Count.Reply.Get> {
        try await self.contract.v2.searches.count.get(AlgoliaAnalyticsContracts.API.V2.Searches.Count.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags))
    }
}
