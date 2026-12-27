public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V3.Patterns {
    public struct Fields: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V3.Patterns {
    public var fields: Algolia.Analytics.Path.V3.Patterns.Fields { .init(contract: contract) }
}

extension Algolia.Analytics.Path.V3.Patterns.Fields {
    public func get() async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.Catalog { try await self.contract.v3.patterns.fields.get().body }

    public func getReply() async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Fields.Reply.GetHeaders, Algolia.Analytics.Catalog> {
        try await self.contract.v3.patterns.fields.get()
    }
}
