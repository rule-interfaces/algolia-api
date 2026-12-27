public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V3.Abtests {
    public struct Estimate: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V3.Abtests {
    public var estimate: Algolia.Analytics.Path.V3.Abtests.Estimate { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V3.Abtests.Estimate {
    public func create(
        configuration: AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Request.Create.Configuration,
        variants: [Algolia.Analytics.AddABTestsVariant]
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.EstimateABTestResponse {
        try await self.contract.v3.abtests.estimate.create(AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Request.Create(configuration: configuration, variants: variants)).body
    }

    public func createReply(
        configuration: AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Request.Create.Configuration,
        variants: [Algolia.Analytics.AddABTestsVariant]
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Reply.CreateHeaders, Algolia.Analytics.EstimateABTestResponse> {
        try await self.contract.v3.abtests.estimate.create(AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate.Request.Create(configuration: configuration, variants: variants))
    }
}
