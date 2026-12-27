public import Algolia_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaContracts.API.V1.Indexes.All {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.Create>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.All.Queries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes/*/queries"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.Create.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.CreateHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.Create.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var requests: [Algolia.SearchQuery]
        public var strategy: AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create.Strategy?

        public init(requests: [Algolia.SearchQuery], strategy: AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create.Strategy? = nil) {
            self.requests = requests
            self.strategy = strategy
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var results: [Algolia.SearchResult]

        public init(results: [Algolia.SearchResult]) {
            self.results = results
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "stopIfEnoughMatches": .stopIfEnoughMatches
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .stopIfEnoughMatches: "stopIfEnoughMatches"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries.Request.Create {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case stopIfEnoughMatches
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.All.Queries.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
