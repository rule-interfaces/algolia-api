public import Algolia_Query_Suggestions_Types

extension Algolia.Query.Suggestions.Path {
    public struct V1: Sendable {
        package let contract: AlgoliaQuerySuggestionsContracts.API
    }
}

extension Algolia.Query.Suggestions.Path {
    public var v1: Algolia.Query.Suggestions.Path.V1 { .init(contract: contract) }
}
