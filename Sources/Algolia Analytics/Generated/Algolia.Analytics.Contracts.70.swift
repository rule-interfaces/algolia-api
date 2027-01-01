public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply
public import JSON

extension Algolia.Analytics.Path.V3.Patterns {
    public struct Scalar: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V3.Patterns {
    public var scalar: Algolia.Analytics.Path.V3.Patterns.Scalar { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V3.Patterns.Scalar {
    public func create(
        metrics: [Algolia.Analytics.FieldReference],
        parameters: [Algolia.Analytics.ParameterDefinition],
        index: String? = nil,
        domain: String? = nil,
        filters: [Algolia.Analytics.FilterDefinition]? = nil
    ) async throws(Algolia.Analytics.Failure) -> JSON {
        try await self.contract.v3.patterns.scalar.create(
            AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.CreateQuery(index: index),
            AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.Create(metrics: metrics, parameters: parameters, domain: domain, filters: filters)
        ).body
    }

    public func createReply(
        metrics: [Algolia.Analytics.FieldReference],
        parameters: [Algolia.Analytics.ParameterDefinition],
        index: String? = nil,
        domain: String? = nil,
        filters: [Algolia.Analytics.FilterDefinition]? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Reply.CreateHeaders, JSON> {
        try await self.contract.v3.patterns.scalar.create(
            AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.CreateQuery(index: index),
            AlgoliaAnalyticsContracts.API.V3.Patterns.Scalar.Request.Create(metrics: metrics, parameters: parameters, domain: domain, filters: filters)
        )
    }
}
