public import Algolia_Query_Suggestions_Types

extension Algolia.Query.Suggestions.Path.V1.Configs {
    public struct Item: Sendable {
        package let contract: AlgoliaQuerySuggestionsContracts.API
        package let indexName: String
    }
}

extension Algolia.Query.Suggestions.Path.V1.Configs {
    public func callAsFunction(_ indexName: String) -> Algolia.Query.Suggestions.Path.V1.Configs.Item { .init(contract: contract, indexName: indexName) }
}

extension Algolia.Query.Suggestions.Path.V1.Configs.Item {
    public func get() async throws(Algolia.Query.Suggestions.Failure) -> Algolia.Query.Suggestions.ConfigurationResponse { try await self.contract.v1.configs.get(indexName: self.indexName) }

    public func replace(
        sourceIndices: [Algolia.Query.Suggestions.SourceIndex],
        languages: Algolia.Query.Suggestions.Languages? = nil,
        exclude: [String]? = nil,
        enablePersonalization: Bool? = nil,
        allowSpecialCharacters: Bool? = nil
    ) async throws(Algolia.Query.Suggestions.Failure) -> Algolia.Query.Suggestions.BaseResponse {
        try await self.contract.v1.configs.replace(
            indexName: self.indexName,
            AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request.Replace(
                sourceIndices: sourceIndices,
                languages: languages,
                exclude: exclude,
                enablePersonalization: enablePersonalization,
                allowSpecialCharacters: allowSpecialCharacters
            )
        )
    }

    public func delete() async throws(Algolia.Query.Suggestions.Failure) -> Algolia.Query.Suggestions.BaseResponse { try await self.contract.v1.configs.delete(indexName: self.indexName) }
}
