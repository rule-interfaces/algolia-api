public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2 {
    public struct Countries: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2 {
    public var countries: Algolia.Analytics.Path.V2.Countries { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Countries {
    public func get(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Countries.Reply.Get {
        try await self.contract.v2.countries.get(
            AlgoliaAnalyticsContracts.API.V2.Countries.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
        ).body
    }

    public func getReply(
        index: String,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Countries.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Countries.Reply.Get> {
        try await self.contract.v2.countries.get(
            AlgoliaAnalyticsContracts.API.V2.Countries.Request.GetQuery(index: index, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
        )
    }
}
