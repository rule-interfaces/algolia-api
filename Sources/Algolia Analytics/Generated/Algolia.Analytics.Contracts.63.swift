public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Abtests {
    public struct Estimate: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2.Abtests {
    public var estimate: Algolia.Analytics.Path.V2.Abtests.Estimate { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V2.Abtests.Estimate {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        configuration: AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create.Configuration,
        variants: [Algolia.Analytics.AddABTestsVariantV2]
    ) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.EstimateABTestResponse {
        try await self.contract.v2.abtests.estimate.create(AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create(configuration: configuration, variants: variants)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createReply(
        configuration: AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create.Configuration,
        variants: [Algolia.Analytics.AddABTestsVariantV2]
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Reply.CreateHeaders, Algolia.Analytics.EstimateABTestResponse> {
        try await self.contract.v2.abtests.estimate.create(AlgoliaAnalyticsContracts.API.V2.Abtests.Estimate.Request.Create(configuration: configuration, variants: variants))
    }
}
