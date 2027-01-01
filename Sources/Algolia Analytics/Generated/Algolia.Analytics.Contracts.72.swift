public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Algolia.Analytics.Path.V3.Patterns {
    public struct Distribution: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V3.Patterns {
    public var distribution: Algolia.Analytics.Path.V3.Patterns.Distribution { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V3.Patterns.Distribution {
    public func create(
        distributions: [Algolia.Analytics.DistributionDefinition],
        parameters: [Algolia.Analytics.ParameterDefinition],
        index: String? = nil,
        domain: String? = nil,
        filters: [Algolia.Analytics.FilterDefinition]? = nil
    ) async throws(Algolia.Analytics.Failure) -> JSON {
        try await self.contract.v3.patterns.distribution.create(
            AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.CreateQuery(index: index),
            AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.Create(distributions: distributions, parameters: parameters, domain: domain, filters: filters)
        ).body
    }

    public func createReply(
        distributions: [Algolia.Analytics.DistributionDefinition],
        parameters: [Algolia.Analytics.ParameterDefinition],
        index: String? = nil,
        domain: String? = nil,
        filters: [Algolia.Analytics.FilterDefinition]? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply.CreateHeaders, JSON> {
        try await self.contract.v3.patterns.distribution.create(
            AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.CreateQuery(index: index),
            AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.Create(distributions: distributions, parameters: parameters, domain: domain, filters: filters)
        )
    }
}
