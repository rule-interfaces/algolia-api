public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Dictionaries.All {
    public struct Languages: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Dictionaries.All {
    public var languages: Algolia.Path.V1.Dictionaries.All.Languages { .init(contract: contract) }
}

extension Algolia.Path.V1.Dictionaries.All.Languages {
    public func get() async throws(Algolia.Failure) -> [String: Algolia.Languages] { try await self.contract.v1.dictionaries.all.languages.get().body }

    public func getReply() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Dictionaries.All.Languages.Reply.GetHeaders, [String: Algolia.Languages]> {
        try await self.contract.v1.dictionaries.all.languages.get()
    }
}
