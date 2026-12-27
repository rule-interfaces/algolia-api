public import Algolia_Query_Suggestions_Types

extension Algolia.Query.Suggestions {
    public struct Path: Sendable {
        package let contract: AlgoliaQuerySuggestionsContracts.API

        public init(_ api: AlgoliaQuerySuggestionsContracts.API) { contract = api }
    }
}
