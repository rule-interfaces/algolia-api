public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V3.Abtests.Item {
    public struct Timeseries: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
        package let id: Int64
    }
}

extension Algolia.Analytics.Path.V3.Abtests.Item {
    public var timeseries: Algolia.Analytics.Path.V3.Abtests.Item.Timeseries { .init(contract: contract, id: id) }
}

extension Algolia.Analytics.Path.V3.Abtests.Item.Timeseries {
    public func get(
        startDate: String? = nil,
        endDate: String? = nil,
        metric: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Metric>? = nil,
        methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Methods>? = nil
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.Timeseries {
        try await self.contract.v3.abtests.timeseries.get(
            id: self.id,
            AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery(startDate: startDate, endDate: endDate, metric: metric, methods: methods)
        ).body
    }

    public func getReply(
        startDate: String? = nil,
        endDate: String? = nil,
        metric: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Metric>? = nil,
        methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Methods>? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply.GetHeaders, Algolia.Analytics.Timeseries> {
        try await self.contract.v3.abtests.timeseries.get(
            id: self.id,
            AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery(startDate: startDate, endDate: endDate, metric: metric, methods: methods)
        )
    }
}
