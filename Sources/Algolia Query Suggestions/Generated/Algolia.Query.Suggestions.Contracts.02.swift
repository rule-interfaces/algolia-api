public import Algolia_Query_Suggestions_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaQuerySuggestionsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configs: Configs.Interface, Sendable {
        public protocol Interface {
            var status: AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status { get }
            func list() async throws(Algolia.Query.Suggestions.Failure) -> [Algolia.Query.Suggestions.ConfigurationResponse]
            func create(_ request: AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request.Create) async throws(Algolia.Query.Suggestions.Failure) -> Algolia.Query.Suggestions.BaseResponse
            func get(indexName: String) async throws(Algolia.Query.Suggestions.Failure) -> Algolia.Query.Suggestions.ConfigurationResponse
            func replace(
                indexName: String,
                _ request: AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request.Replace
            ) async throws(Algolia.Query.Suggestions.Failure) -> Algolia.Query.Suggestions.BaseResponse
            func delete(indexName: String) async throws(Algolia.Query.Suggestions.Failure) -> Algolia.Query.Suggestions.BaseResponse
        }
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs: HTTP.Interface {}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/configs"
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/configs"
        HTTP.Body.json(AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request.Create.self)
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/configs"
        \.indexName
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "1/configs"
        \.indexName
        HTTP.Body.json(AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request.Replace.self)
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/configs"
        \.indexName
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs {
    public enum Request {}
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        @Named("sourceIndices")
        public var sourceIndices: [Algolia.Query.Suggestions.SourceIndex]
        public var languages: Algolia.Query.Suggestions.Languages?
        public var exclude: [String]?
        @Named("enablePersonalization")
        public var enablePersonalization: Bool?
        @Named("allowSpecialCharacters")
        public var allowSpecialCharacters: Bool?

        public init(
            indexName: String,
            sourceIndices: [Algolia.Query.Suggestions.SourceIndex],
            languages: Algolia.Query.Suggestions.Languages? = nil,
            exclude: [String]? = nil,
            enablePersonalization: Bool? = nil,
            allowSpecialCharacters: Bool? = nil
        ) {
            self.indexName = indexName
            self.sourceIndices = sourceIndices
            self.languages = languages
            self.exclude = exclude
            self.enablePersonalization = enablePersonalization
            self.allowSpecialCharacters = allowSpecialCharacters
        }
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("sourceIndices")
        public var sourceIndices: [Algolia.Query.Suggestions.SourceIndex]
        public var languages: Algolia.Query.Suggestions.Languages?
        public var exclude: [String]?
        @Named("enablePersonalization")
        public var enablePersonalization: Bool?
        @Named("allowSpecialCharacters")
        public var allowSpecialCharacters: Bool?

        public init(
            sourceIndices: [Algolia.Query.Suggestions.SourceIndex],
            languages: Algolia.Query.Suggestions.Languages? = nil,
            exclude: [String]? = nil,
            enablePersonalization: Bool? = nil,
            allowSpecialCharacters: Bool? = nil
        ) {
            self.sourceIndices = sourceIndices
            self.languages = languages
            self.exclude = exclude
            self.enablePersonalization = enablePersonalization
            self.allowSpecialCharacters = allowSpecialCharacters
        }
    }
}
