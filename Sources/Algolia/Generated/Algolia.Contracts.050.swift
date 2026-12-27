public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1 {
    public struct Indexes: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1 {
    public var indexes: Algolia.Path.V1.Indexes { .init(contract: contract) }
}

extension Algolia.Path.V1.Indexes {
    public func list(page: Int64? = nil, hitsPerPage: Int64? = nil) async throws(Algolia.Failure) -> Algolia.ListIndicesResponse {
        try await self.contract.v1.indexes.list(AlgoliaContracts.API.V1.Indexes.Request.ListQuery(page: page, hitsPerPage: hitsPerPage)).body
    }

    public func listReply(
        page: Int64? = nil,
        hitsPerPage: Int64? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Reply.ListHeaders, Algolia.ListIndicesResponse> {
        try await self.contract.v1.indexes.list(AlgoliaContracts.API.V1.Indexes.Request.ListQuery(page: page, hitsPerPage: hitsPerPage))
    }
}
