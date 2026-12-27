public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V3 {
    public struct Abtests: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V3 {
    public var abtests: Algolia.Analytics.Path.V3.Abtests { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V3.Abtests {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        indexPrefix: String? = nil,
        indexSuffix: String? = nil,
        direction: AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Direction? = nil,
        methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Methods>? = nil
    ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.List {
        try await self.contract.v3.abtests.list(
            AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery(offset: offset, limit: limit, indexPrefix: indexPrefix, indexSuffix: indexSuffix, direction: direction, methods: methods)
        ).body
    }

    public func create(
        name: String,
        variants: [Algolia.Analytics.AddABTestsVariant],
        metrics: [Algolia.Analytics.CreateMetric],
        endAt: String,
        hypothesis: String? = nil,
        configuration: Algolia.Analytics.ABTestConfiguration? = nil
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.ABTestResponse {
        try await self.contract.v3.abtests.create(
            AlgoliaAnalyticsContracts.API.V3.Abtests.Request.Create(name: name, variants: variants, metrics: metrics, endAt: endAt, hypothesis: hypothesis, configuration: configuration)
        ).body
    }

    public func listReply(
        offset: Int64? = nil,
        limit: Int64? = nil,
        indexPrefix: String? = nil,
        indexSuffix: String? = nil,
        direction: AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Direction? = nil,
        methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Methods>? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.ListHeaders, AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.List> {
        try await self.contract.v3.abtests.list(
            AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery(offset: offset, limit: limit, indexPrefix: indexPrefix, indexSuffix: indexSuffix, direction: direction, methods: methods)
        )
    }

    public func createReply(
        name: String,
        variants: [Algolia.Analytics.AddABTestsVariant],
        metrics: [Algolia.Analytics.CreateMetric],
        endAt: String,
        hypothesis: String? = nil,
        configuration: Algolia.Analytics.ABTestConfiguration? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.CreateHeaders, Algolia.Analytics.ABTestResponse> {
        try await self.contract.v3.abtests.create(
            AlgoliaAnalyticsContracts.API.V3.Abtests.Request.Create(name: name, variants: variants, metrics: metrics, endAt: endAt, hypothesis: hypothesis, configuration: configuration)
        )
    }
}
