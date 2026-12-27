public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Index {
    public struct Settings: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1.Index {
    public var settings: Algolia.Path.V1.Index.Settings { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Path.V1.Index.Settings {
    public func get(getVersion: Int64? = nil) async throws(Algolia.Failure) -> Algolia.SettingsResponse {
        try await self.contract.v1.indexes.settings.get(indexName: self.indexName, AlgoliaContracts.API.V1.Indexes.Settings.Request.GetQuery(getVersion: getVersion)).body
    }

    public func replace(
        _ query: AlgoliaContracts.API.V1.Indexes.Settings.Request.ReplaceQuery,
        _ request: AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace
    ) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.indexes.settings.replace(indexName: self.indexName, query, request).body
    }

    public func getReply(getVersion: Int64? = nil) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Settings.Reply.GetHeaders, Algolia.SettingsResponse> {
        try await self.contract.v1.indexes.settings.get(indexName: self.indexName, AlgoliaContracts.API.V1.Indexes.Settings.Request.GetQuery(getVersion: getVersion))
    }

    public func replaceReply(
        _ query: AlgoliaContracts.API.V1.Indexes.Settings.Request.ReplaceQuery,
        _ request: AlgoliaContracts.API.V1.Indexes.Settings.Request.Replace
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Settings.Reply.ReplaceHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.indexes.settings.replace(indexName: self.indexName, query, request)
    }
}
