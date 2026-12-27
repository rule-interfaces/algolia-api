public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2 {
    public struct Attribute: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
        package let attribute: String
    }
}

extension Algolia.Analytics.Path.V2 {
    public func attribute(_ attribute: String) -> Algolia.Analytics.Path.V2.Attribute { .init(contract: contract, attribute: attribute) }
}

extension Algolia.Analytics.Path.V2.Attribute {
    public func get(
        index: String,
        search: String? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.GetTopFilterForAttributeResponse {
        try await self.contract.v2.filters.get(
            attribute: self.attribute,
            AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetAttributeQuery(index: index, search: search, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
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
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetAttributeHeaders, Algolia.Analytics.GetTopFilterForAttributeResponse> {
        try await self.contract.v2.filters.get(
            attribute: self.attribute,
            AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetAttributeQuery(index: index, search: search, startDate: startDate, endDate: endDate, limit: limit, offset: offset, tags: tags)
        )
    }
}
