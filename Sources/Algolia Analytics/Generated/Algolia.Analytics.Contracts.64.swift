public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V2.Abtests {
    public struct Item: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
        package let id: Int64
    }
}

extension Algolia.Analytics.Path.V2.Abtests {
    public func callAsFunction(_ id: Int64) -> Algolia.Analytics.Path.V2.Abtests.Item { .init(contract: contract, id: id) }
}

extension Algolia.Analytics.Path.V2.Abtests.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.ABTestV2 { try await self.contract.v2.abtests.get(id: self.id).body }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.ABTestResponse { try await self.contract.v2.abtests.delete(id: self.id).body }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func stop() async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.ABTestResponse { try await self.contract.v2.abtests.stop(id: self.id).body }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func getReply() async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.GetHeaders, Algolia.Analytics.ABTestV2> {
        try await self.contract.v2.abtests.get(id: self.id)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func deleteReply() async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.DeleteHeaders, Algolia.Analytics.ABTestResponse> {
        try await self.contract.v2.abtests.delete(id: self.id)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func stopReply() async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Abtests.Reply.StopHeaders, Algolia.Analytics.ABTestResponse> {
        try await self.contract.v2.abtests.stop(id: self.id)
    }
}
