public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Searches {
    public struct NoResultRate: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Searches {
    public var noResultRate: Algolia.Analytics.Path.V2.Searches.NoResultRate { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Searches.NoResultRate {
    public func get(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Reply.Get {
        try await self.contract.v2.searches.noResultRate.get(
            AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags)
        ).body
    }

    public func getReply(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure)
        -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Reply.Get>
    {
        try await self.contract.v2.searches.noResultRate.get(AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, tags: tags))
    }
}
