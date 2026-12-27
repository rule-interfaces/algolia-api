public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1.Dictionaries.All {
    public struct Settings: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Dictionaries.All {
    public var settings: Algolia.Path.V1.Dictionaries.All.Settings { .init(contract: contract) }
}

extension Algolia.Path.V1.Dictionaries.All.Settings {
    public func get() async throws(Algolia.Failure) -> AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply.Get { try await self.contract.v1.dictionaries.all.settings.get().body }

    public func replace(disableStandardEntries: Algolia.StandardEntries) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.dictionaries.all.settings.replace(AlgoliaContracts.API.V1.Dictionaries.All.Settings.Request.Replace(disableStandardEntries: disableStandardEntries)).body
    }

    public func getReply() async throws(Algolia.Failure)
        -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply.GetHeaders, AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply.Get>
    {
        try await self.contract.v1.dictionaries.all.settings.get()
    }

    public func replaceReply(
        disableStandardEntries: Algolia.StandardEntries
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Dictionaries.All.Settings.Reply.ReplaceHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.dictionaries.all.settings.replace(AlgoliaContracts.API.V1.Dictionaries.All.Settings.Request.Replace(disableStandardEntries: disableStandardEntries))
    }
}
