public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2 {
    public struct Abtests: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2 {
    public var abtests: Algolia.Analytics.Path.V2.Abtests { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Abtests {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        indexPrefix: String? = nil,
        indexSuffix: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.List {
        try await self.contract.v2.abtests.list(AlgoliaAnalyticsContracts.API.V2.Abtests.Request.ListQuery(offset: offset, limit: limit, indexPrefix: indexPrefix, indexSuffix: indexSuffix)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(name: String, variants: [Algolia.Analytics.AddABTestsVariantV2], endAt: String) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.ABTestResponse {
        try await self.contract.v2.abtests.create(AlgoliaAnalyticsContracts.API.V2.Abtests.Request.Create(name: name, variants: variants, endAt: endAt)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listReply(
        offset: Int64? = nil,
        limit: Int64? = nil,
        indexPrefix: String? = nil,
        indexSuffix: String? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.ListHeaders, AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.List> {
        try await self.contract.v2.abtests.list(AlgoliaAnalyticsContracts.API.V2.Abtests.Request.ListQuery(offset: offset, limit: limit, indexPrefix: indexPrefix, indexSuffix: indexSuffix))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createReply(
        name: String,
        variants: [Algolia.Analytics.AddABTestsVariantV2],
        endAt: String
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.CreateHeaders, Algolia.Analytics.ABTestResponse> {
        try await self.contract.v2.abtests.create(AlgoliaAnalyticsContracts.API.V2.Abtests.Request.Create(name: name, variants: variants, endAt: endAt))
    }
}
