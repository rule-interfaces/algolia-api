public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Filters {
    public struct NoResults: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Filters {
    public var noResults: Algolia.Analytics.Path.V2.Filters.NoResults { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Filters.NoResults {
    public func get(
        index: String,
        search: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.GetTopFiltersNoResultsResponse {
        try await self.contract.v2.filters.noResults.get(
            AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Request.GetQuery(index: index, search: search, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
        ).body
    }

    public func getReply(
        index: String,
        search: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Reply.GetHeaders, Algolia.Analytics.GetTopFiltersNoResultsResponse> {
        try await self.contract.v2.filters.noResults.get(
            AlgoliaAnalyticsContracts.API.V2.Filters.NoResults.Request.GetQuery(index: index, search: search, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
        )
    }
}
