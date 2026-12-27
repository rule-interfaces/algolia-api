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
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(indexName: String) async throws(Algolia.Query.Suggestions.Failure) -> AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply.Get
        }
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Logs: HTTP.Interface {}

extension AlgoliaQuerySuggestionsContracts.API.V1.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/logs"
        \.indexName
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Logs {
    public enum Reply {}
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var timestamp: String?
        public var level: AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply.Get.Level?
        public var message: String?
        @Named("contextLevel")
        public var contextLevel: Int64?

        public init(timestamp: String? = nil, level: AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply.Get.Level? = nil, message: String? = nil, contextLevel: Int64? = nil) {
            self.timestamp = timestamp
            self.level = level
            self.message = message
            self.contextLevel = contextLevel
        }
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply.Get.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SKIP": .skip
            case "INFO": .info
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .skip: "SKIP"
        case .info: "INFO"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension AlgoliaQuerySuggestionsContracts.API.V1.Logs.Reply.Get {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case skip
        case info
        case error
        case other(String)
    }
}
