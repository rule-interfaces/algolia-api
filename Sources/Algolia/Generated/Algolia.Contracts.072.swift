public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1 {
    public struct Logs: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1 {
    public var logs: Algolia.Path.V1.Logs { .init(contract: contract) }
}

extension Algolia.Path.V1.Logs {
    public func list(
        offset: Int64? = nil,
        length: Int64? = nil,
        indexName: String? = nil,
        type: AlgoliaContracts.API.V1.Logs.Request.ListQuery.TypeValue? = nil
    ) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Logs.Reply.List {
        try await self.contract.v1.logs.list(AlgoliaContracts.API.V1.Logs.Request.ListQuery(offset: offset, length: length, indexName: indexName, type: type)).body
    }

    public func listReply(
        offset: Int64? = nil,
        length: Int64? = nil,
        indexName: String? = nil,
        type: AlgoliaContracts.API.V1.Logs.Request.ListQuery.TypeValue? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Logs.Reply.ListHeaders, AlgoliaContracts.API.V1.Logs.Reply.List> {
        try await self.contract.v1.logs.list(AlgoliaContracts.API.V1.Logs.Request.ListQuery(offset: offset, length: length, indexName: indexName, type: type))
    }
}
