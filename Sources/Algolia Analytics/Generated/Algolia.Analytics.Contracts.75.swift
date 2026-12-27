public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V3.Abtests {
    public struct Item: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
        package let id: Int64
    }
}

extension Algolia.Analytics.Path.V3.Abtests {
    public func callAsFunction(_ id: Int64) -> Algolia.Analytics.Path.V3.Abtests.Item { .init(contract: contract, id: id) }
}

extension Algolia.Analytics.Path.V3.Abtests.Item {
    public func get(methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery.Methods>? = nil) async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.ABTest {
        try await self.contract.v3.abtests.get(id: self.id, AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery(methods: methods)).body
    }

    public func delete() async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.ABTestResponse { try await self.contract.v3.abtests.delete(id: self.id).body }

    public func stop() async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.ABTestResponse { try await self.contract.v3.abtests.stop(id: self.id).body }

    public func getReply(
        methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery.Methods>? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.GetHeaders, Algolia.Analytics.ABTest> {
        try await self.contract.v3.abtests.get(id: self.id, AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery(methods: methods))
    }

    public func deleteReply() async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.DeleteHeaders, Algolia.Analytics.ABTestResponse> {
        try await self.contract.v3.abtests.delete(id: self.id)
    }

    public func stopReply() async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.StopHeaders, Algolia.Analytics.ABTestResponse> {
        try await self.contract.v3.abtests.stop(id: self.id)
    }
}
