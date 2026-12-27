import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Query.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationResponse: Hashable, Sendable, JSON.Coded {
        @Named("appID")
        public var appId: String
        @Named("indexName")
        public var indexName: String
        @Named("sourceIndices")
        public var sourceIndices: [Algolia.Query.Suggestions.SourceIndex]
        public var languages: Algolia.Query.Suggestions.Languages
        @Named("enablePersonalization")
        public var enablePersonalization: Bool
        @Named("allowSpecialCharacters")
        public var allowSpecialCharacters: Bool
        public var exclude: [String]?

        public init(
            appId: String,
            indexName: String,
            sourceIndices: [Algolia.Query.Suggestions.SourceIndex],
            languages: Algolia.Query.Suggestions.Languages,
            enablePersonalization: Bool,
            allowSpecialCharacters: Bool,
            exclude: [String]? = nil
        ) {
            self.appId = appId
            self.indexName = indexName
            self.sourceIndices = sourceIndices
            self.languages = languages
            self.enablePersonalization = enablePersonalization
            self.allowSpecialCharacters = allowSpecialCharacters
            self.exclude = exclude
        }
    }
}
