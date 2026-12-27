public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2 {
    public struct Filters: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2 {
    public var filters: Algolia.Analytics.Path.V2.Filters { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Filters {
    public func get(
        index: String,
        search: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.GetTopFilterAttributesResponse {
        try await self.contract.v2.filters.get(
            AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetQuery(index: index, search: search, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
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
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetQueryHeaders, Algolia.Analytics.GetTopFilterAttributesResponse> {
        try await self.contract.v2.filters.get(
            AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetQuery(index: index, search: search, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
        )
    }
}
