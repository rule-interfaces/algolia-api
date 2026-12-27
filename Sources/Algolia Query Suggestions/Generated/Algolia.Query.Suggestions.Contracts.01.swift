public import Algolia_Query_Suggestions_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(indexName: String) async throws(Algolia.Query.Suggestions.Failure) -> AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status.Reply.Get
        }
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status: HTTP.Interface {}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/configs"
        \.indexName
        "status"
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status {
    public enum Reply {}
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Configs.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String?
        @Named("isRunning")
        public var isRunning: Bool?
        @Named("lastBuiltAt")
        public var lastBuiltAt: String?
        @Named("lastSuccessfulBuiltAt")
        public var lastSuccessfulBuiltAt: String?
        @Named("lastSuccessfulBuildDuration")
        public var lastSuccessfulBuildDuration: String?

        public init(indexName: String? = nil, isRunning: Bool? = nil, lastBuiltAt: String? = nil, lastSuccessfulBuiltAt: String? = nil, lastSuccessfulBuildDuration: String? = nil) {
            self.indexName = indexName
            self.isRunning = isRunning
            self.lastBuiltAt = lastBuiltAt
            self.lastSuccessfulBuiltAt = lastSuccessfulBuiltAt
            self.lastSuccessfulBuildDuration = lastSuccessfulBuildDuration
        }
    }
}
