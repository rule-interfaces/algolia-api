public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V3.Abtests.Item {
    public struct Settings: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
        package let id: Int64
    }
}

extension Algolia.Analytics.Path.V3.Abtests.Item {
    public var settings: Algolia.Analytics.Path.V3.Abtests.Item.Settings { .init(contract: contract, id: id) }
}

extension Algolia.Analytics.Path.V3.Abtests.Item.Settings {
    public func get() async throws(Algolia.Analytics.Failure) -> Algolia.Analytics.ABTestSettingsResponse { try await self.contract.v3.abtests.settings.get(id: self.id).body }

    public func getReply() async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply.GetHeaders, Algolia.Analytics.ABTestSettingsResponse> {
        try await self.contract.v3.abtests.settings.get(id: self.id)
    }
}
