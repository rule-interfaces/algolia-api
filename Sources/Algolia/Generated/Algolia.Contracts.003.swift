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
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.Create>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Objects: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.All.Objects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes/*/objects"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.Create.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.CreateHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.Create.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Objects {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.All.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var requests: [AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create.Requests]

        public init(requests: [AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create.Requests]) {
            self.requests = requests
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Objects {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.All.Objects.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Objects.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var results: [JSON]
        public var message: String?

        public init(results: [JSON], message: String? = nil) {
            self.results = results
            self.message = message
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Objects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        @Named("indexName")
        public var indexName: String
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?

        public init(objectId: String, indexName: String, attributesToRetrieve: [String]? = nil) {
            self.objectId = objectId
            self.indexName = indexName
            self.attributesToRetrieve = attributesToRetrieve
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.All.Objects.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
