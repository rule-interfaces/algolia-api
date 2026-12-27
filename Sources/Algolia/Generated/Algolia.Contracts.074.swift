public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1 {
    public struct Compositions: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1 {
    public var compositions: Algolia.Path.V1.Compositions { .init(contract: contract) }
}

extension Algolia.Path.V1.Compositions {
    public func list(page: Int64? = nil, hitsPerPage: Int64? = nil) async throws(Algolia.Failure) -> Algolia.ListCompositionsResponse {
        try await self.contract.v1.compositions.list(AlgoliaContracts.API.V1.Compositions.Request.ListQuery(page: page, hitsPerPage: hitsPerPage)).body
    }

    public func listReply(
        page: Int64? = nil,
        hitsPerPage: Int64? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.ListHeaders, Algolia.ListCompositionsResponse> {
        try await self.contract.v1.compositions.list(AlgoliaContracts.API.V1.Compositions.Request.ListQuery(page: page, hitsPerPage: hitsPerPage))
    }
}
