public import Algolia_Query_Suggestions_Types

extension Algolia.Query.Suggestions.Path.V1.Configs.Item {
    public struct Status: Sendable {
        package let contract: AlgoliaQuerySuggestionsContracts.API
        package let indexName: String
    }
}

extension Algolia.Query.Suggestions.Path.V1.Configs.Item {
    public var status: Algolia.Query.Suggestions.Path.V1.Configs.Item.Status { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Query.Suggestions.Path.V1.Configs.Item.Status {
    public func get() async throws(Algolia.Query.Suggestions.Failure) -> AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status.Reply.Get {
        try await self.contract.v1.configs.status.get(indexName: self.indexName)
    }
}
