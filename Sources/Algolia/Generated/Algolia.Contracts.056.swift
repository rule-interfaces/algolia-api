public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1 {
    public struct Keys: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1 {
    public var keys: Algolia.Path.V1.Keys { .init(contract: contract) }
}

extension Algolia.Path.V1.Keys {
    public func list() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Keys.Reply.List { try await self.contract.v1.keys.list().body }

    public func create(
        acl: [AlgoliaContracts.API.V1.Keys.Request.Create.Acl],
        description: String? = nil,
        indexes: [String]? = nil,
        maxHitsPerQuery: Int64? = nil,
        maxQueriesPerIpPerHour: Int64? = nil,
        queryParameters: String? = nil,
        referers: [String]? = nil,
        validity: Int64? = nil
    ) async throws(Algolia.Failure) -> Algolia.AddApiKeyResponse {
        try await self.contract.v1.keys.create(
            AlgoliaContracts.API.V1.Keys.Request.Create(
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

    public func listReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.ListHeaders, AlgoliaContracts.API.V1.Keys.Reply.List> {
        try await self.contract.v1.keys.list()
    }

    public func createReply(
        acl: [AlgoliaContracts.API.V1.Keys.Request.Create.Acl],
        description: String? = nil,
        indexes: [String]? = nil,
        maxHitsPerQuery: Int64? = nil,
        maxQueriesPerIpPerHour: Int64? = nil,
        queryParameters: String? = nil,
        referers: [String]? = nil,
        validity: Int64? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Keys.Reply.CreateHeaders, Algolia.AddApiKeyResponse> {
        try await self.contract.v1.keys.create(
            AlgoliaContracts.API.V1.Keys.Request.Create(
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
}
