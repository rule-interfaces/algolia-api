public import Algolia_Query_Suggestions_Types

extension Algolia.Query.Suggestions.Path.V1 {
    public struct Configs: Sendable {
        package let contract: AlgoliaQuerySuggestionsContracts.API
    }
}

extension Algolia.Query.Suggestions.Path.V1 {
    public var configs: Algolia.Query.Suggestions.Path.V1.Configs { .init(contract: contract) }
}

extension Algolia.Query.Suggestions.Path.V1.Configs {
    public func list() async throws(Algolia.Query.Suggestions.Failure) -> [Algolia.Query.Suggestions.ConfigurationResponse] { try await self.contract.v1.configs.list() }

    public func create(
        indexName: String,
        sourceIndices: [Algolia.Query.Suggestions.SourceIndex],
        languages: Algolia.Query.Suggestions.Languages? = nil,
        exclude: [String]? = nil,
        enablePersonalization: Bool? = nil,
        allowSpecialCharacters: Bool? = nil
    ) async throws(Algolia.Query.Suggestions.Failure) -> Algolia.Query.Suggestions.BaseResponse {
        try await self.contract.v1.configs.create(
            AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request.Create(
                indexName: indexName,
                sourceIndices: sourceIndices,
                languages: languages,
                exclude: exclude,
                enablePersonalization: enablePersonalization,
                allowSpecialCharacters: allowSpecialCharacters
            )
        )
    }
}
