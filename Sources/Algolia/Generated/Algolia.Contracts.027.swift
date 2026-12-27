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

extension AlgoliaContracts.API.V1.Clusters.Mapping {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders,
                _ request: AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.Create
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.CreateHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.Create>
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/clusters/mapping/batch"
        HTTP.Header.record(AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders.self)
        HTTP.Body.json(AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.Create.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.Create.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAlgoliaUserId: String

        public init(xAlgoliaUserId: String) {
            self.xAlgoliaUserId = xAlgoliaUserId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cluster: String
        public var users: [String]

        public init(cluster: String, users: [String]) {
            self.cluster = cluster
            self.users = users
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String

        public init(createdAt: String) {
            self.createdAt = createdAt
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders {
    public static var names: [String] { ["X-Algolia-User-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAlgoliaUserId: values.xAlgoliaUserId)
    }

    public var values: Values { .init(xAlgoliaUserId: xAlgoliaUserId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Algolia-User-ID")
        public var xAlgoliaUserId: String

        public init(xAlgoliaUserId: String) {
            self.xAlgoliaUserId = xAlgoliaUserId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Batch.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
