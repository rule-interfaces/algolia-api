public import Algolia_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Path.V1 {
    public struct Dictionary: Sendable {
        package let contract: AlgoliaContracts.API
        package let dictionaryName: String
    }
}

extension Algolia.Path.V1 {
    public func dictionary(_ dictionaryName: String) -> Algolia.Path.V1.Dictionary { .init(contract: contract, dictionaryName: dictionaryName) }
}

extension Algolia.Path.V1.Dictionary {
    public func batch(requests: [AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests], clearExistingDictionaryEntries: Bool? = nil) async throws(Algolia.Failure) -> Algolia.UpdatedAtResponse {
        try await self.contract.v1.dictionaries.batch(
            dictionaryName: self.dictionaryName,
            AlgoliaContracts.API.V1.Dictionaries.Request.Batch(requests: requests, clearExistingDictionaryEntries: clearExistingDictionaryEntries)
        ).body
    }

    public func search(
        query: String,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil,
        language: AlgoliaContracts.API.V1.Dictionaries.Request.Search.Language? = nil
    ) async throws(Algolia.Failure) -> Algolia.SearchDictionaryEntriesResponse {
        try await self.contract.v1.dictionaries.search(
            dictionaryName: self.dictionaryName,
            AlgoliaContracts.API.V1.Dictionaries.Request.Search(query: query, page: page, hitsPerPage: hitsPerPage, language: language)
        ).body
    }

    public func batchReply(
        requests: [AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests],
        clearExistingDictionaryEntries: Bool? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Dictionaries.Reply.BatchHeaders, Algolia.UpdatedAtResponse> {
        try await self.contract.v1.dictionaries.batch(
            dictionaryName: self.dictionaryName,
            AlgoliaContracts.API.V1.Dictionaries.Request.Batch(requests: requests, clearExistingDictionaryEntries: clearExistingDictionaryEntries)
        )
    }

    public func searchReply(
        query: String,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil,
        language: AlgoliaContracts.API.V1.Dictionaries.Request.Search.Language? = nil
    ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Dictionaries.Reply.SearchHeaders, Algolia.SearchDictionaryEntriesResponse> {
        try await self.contract.v1.dictionaries.search(
            dictionaryName: self.dictionaryName,
            AlgoliaContracts.API.V1.Dictionaries.Request.Search(query: query, page: page, hitsPerPage: hitsPerPage, language: language)
        )
    }
}
