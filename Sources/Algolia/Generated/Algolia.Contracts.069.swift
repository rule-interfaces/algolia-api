public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Security {
    public struct Sources: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Security {
    public var sources: Algolia.Path.V1.Security.Sources { .init(contract: contract) }
}

extension Algolia.Path.V1.Security.Sources {
    public func list() async throws(Algolia.Failure) -> [Algolia.Source] { try await self.contract.v1.security.sources.list().body }

    public func replace(_ request: [Algolia.Source]) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Security.Sources.Reply.Replace {
        try await self.contract.v1.security.sources.replace(request).body
    }

    public func listReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Security.Sources.Reply.ListHeaders, [Algolia.Source]> {
        try await self.contract.v1.security.sources.list()
    }

    public func replaceReply(
        _ request: [Algolia.Source]
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Security.Sources.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Security.Sources.Reply.Replace> {
        try await self.contract.v1.security.sources.replace(request)
    }
}
