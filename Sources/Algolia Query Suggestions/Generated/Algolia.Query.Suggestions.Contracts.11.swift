public import Algolia_Query_Suggestions_Types

extension Algolia.Query.Suggestions.Path.V1 {
    public struct Logs: Sendable {
        package let contract: AlgoliaQuerySuggestionsContracts.API
    }
}

extension Algolia.Query.Suggestions.Path.V1 {
    public var logs: Algolia.Query.Suggestions.Path.V1.Logs { .init(contract: contract) }
}
