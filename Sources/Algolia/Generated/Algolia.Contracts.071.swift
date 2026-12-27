public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Security {
    public struct Source: Sendable {
        package let contract: AlgoliaContracts.API
        package let source: String
    }
}

extension Algolia.Path.V1.Security {
    public func source(_ source: String) -> Algolia.Path.V1.Security.Source { .init(contract: contract, source: source) }
}

extension Algolia.Path.V1.Security.Source {
    public func delete() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Security.Sources.Reply.Delete { try await self.contract.v1.security.sources.delete(source: self.source).body }

    public func deleteReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Security.Sources.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Security.Sources.Reply.Delete> {
        try await self.contract.v1.security.sources.delete(source: self.source)
    }
}
