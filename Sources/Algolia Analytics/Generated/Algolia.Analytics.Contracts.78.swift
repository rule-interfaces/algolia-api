public import Algolia_Analytics_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Analytics.Path.V3.Abtests.Item {
    public struct VariantId: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
        package let id: Int64
        package let variantId: Int64
    }
}

extension Algolia.Analytics.Path.V3.Abtests.Item {
    public func variantId(_ variantId: Int64) -> Algolia.Analytics.Path.V3.Abtests.Item.VariantId { .init(contract: contract, id: id, variantId: variantId) }
}

extension Algolia.Analytics.Path.V3.Abtests.Item.VariantId {
    public func update(saveFeaturesSettings: Bool? = nil) async throws(Algolia.Analytics.Failure) {
        _ = try await self.contract.v3.abtests.settings.update(
            id: self.id,
            variantId: self.variantId,
            AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Request.Update(saveFeaturesSettings: saveFeaturesSettings)
        )
    }

    public func apply() async throws(Algolia.Analytics.Failure) { _ = try await self.contract.v3.abtests.settings.apply(id: self.id, variantId: self.variantId) }

    public func updateReply(
        saveFeaturesSettings: Bool? = nil
    ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply.UpdateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v3.abtests.settings.update(
            id: self.id,
            variantId: self.variantId,
            AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Request.Update(saveFeaturesSettings: saveFeaturesSettings)
        )
    }

    public func applyReply() async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Settings.Reply.ApplyHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v3.abtests.settings.apply(id: self.id, variantId: self.variantId)
    }
}
