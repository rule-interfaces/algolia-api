public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Security.Sources {
    public struct Append: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Security.Sources {
    public var append: Algolia.Path.V1.Security.Sources.Append { .init(contract: contract) }
}

extension Algolia.Path.V1.Security.Sources.Append {
    public func create(source: String, description: String? = nil) async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Security.Sources.Append.Reply.Create {
        try await self.contract.v1.security.sources.append.create(AlgoliaContracts.API.V1.Security.Sources.Append.Request.Create(source: source, description: description)).body
    }

    public func createReply(
        source: String,
        description: String? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Security.Sources.Append.Reply.CreateHeaders, AlgoliaContracts.API.V1.Security.Sources.Append.Reply.Create> {
        try await self.contract.v1.security.sources.append.create(AlgoliaContracts.API.V1.Security.Sources.Append.Request.Create(source: source, description: description))
    }
}
