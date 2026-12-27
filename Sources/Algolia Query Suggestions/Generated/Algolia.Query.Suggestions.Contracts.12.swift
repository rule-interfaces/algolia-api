public import Algolia_Query_Suggestions_Types

extension Algolia.Query.Suggestions.Path.V1.Logs {
    public struct Item: Sendable {
        package let contract: AlgoliaQuerySuggestionsContracts.API
        package let indexName: String
    }
}

extension Algolia.Query.Suggestions.Path.V1.Logs {
    public func callAsFunction(_ indexName: String) -> Algolia.Query.Suggestions.Path.V1.Logs.Item { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Query.Suggestions.Path.V1.Logs.Item {
    public func get() async throws(Algolia.Query.Suggestions.Failure) -> AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply.Get { try await self.contract.v1.logs.get(indexName: self.indexName) }
}
