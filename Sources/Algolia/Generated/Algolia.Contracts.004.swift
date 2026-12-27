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
    public struct Recommendations: Recommendations.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AlgoliaContracts.API.V1.Indexes.All.Recommendations.Request.Create
            ) async throws(Algolia.Failure)
                -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.Create>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Recommendations: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.All.Recommendations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes/*/recommendations"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.All.Recommendations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.Create.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.Create.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Recommendations {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.All.Recommendations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var requests: [Algolia.RecommendationsRequest]

        public init(requests: [Algolia.RecommendationsRequest]) {
            self.requests = requests
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Recommendations {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var results: [Algolia.RecommendationsResults]

        public init(results: [Algolia.RecommendationsResults]) {
            self.results = results
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.All.Recommendations.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
