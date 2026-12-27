public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1 {
    public struct Key: Sendable {
        package let contract: AlgoliaContracts.API
        package let key: String
    }
}

extension Algolia.Path.V1 {
    public func key(_ key: String) -> Algolia.Path.V1.Key { .init(contract: contract, key: key) }
}

extension Algolia.Path.V1.Key {
    public func get() async throws(Algolia.Failure) -> Algolia.GetApiKeyResponse { try await self.contract.v1.keys.get(key: self.key).body }

    public func replace(
        acl: [AlgoliaContracts.API.V1.Keys.Request.Replace.Acl],
        description: String? = nil,
        indexes: [String]? = nil,
        maxHitsPerQuery: Int64? = nil,
        maxQueriesPerIpPerHour: Int64? = nil,
        queryParameters: String? = nil,
        referers: [String]? = nil,
        validity: Int64? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Keys.Reply.Replace {
        try await self.contract.v1.keys.replace(
            key: self.key,
            AlgoliaContracts.API.V1.Keys.Request.Replace(
                acl: acl,
                description: description,
                indexes: indexes,
                maxHitsPerQuery: maxHitsPerQuery,
                maxQueriesPerIpPerHour: maxQueriesPerIpPerHour,
                queryParameters: queryParameters,
                referers: referers,
                validity: validity
            )
        ).body
    }

    public func delete() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Keys.Reply.Delete { try await self.contract.v1.keys.delete(key: self.key).body }

    public func restore() async throws(Algolia.Failure) -> Algolia.AddApiKeyResponse { try await self.contract.v1.keys.restore(key: self.key).body }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.GetHeaders, Algolia.GetApiKeyResponse> {
        try await self.contract.v1.keys.get(key: self.key)
    }

    public func replaceReply(
        acl: [AlgoliaContracts.API.V1.Keys.Request.Replace.Acl],
        description: String? = nil,
        indexes: [String]? = nil,
        maxHitsPerQuery: Int64? = nil,
        maxQueriesPerIpPerHour: Int64? = nil,
        queryParameters: String? = nil,
        referers: [String]? = nil,
        validity: Int64? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Keys.Reply.Replace> {
        try await self.contract.v1.keys.replace(
            key: self.key,
            AlgoliaContracts.API.V1.Keys.Request.Replace(
                acl: acl,
                description: description,
                indexes: indexes,
                maxHitsPerQuery: maxHitsPerQuery,
                maxQueriesPerIpPerHour: maxQueriesPerIpPerHour,
                queryParameters: queryParameters,
                referers: referers,
                validity: validity
            )
        )
    }

    public func deleteReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Keys.Reply.Delete> {
        try await self.contract.v1.keys.delete(key: self.key)
    }

    public func restoreReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.RestoreHeaders, Algolia.AddApiKeyResponse> {
        try await self.contract.v1.keys.restore(key: self.key)
    }
}
