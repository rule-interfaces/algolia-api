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

extension AlgoliaContracts.API.V1.Clusters {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mapping: Mapping.Interface, Sendable {
        public protocol Interface {
            var batch: AlgoliaContracts.API.V1.Clusters.Mapping.Batch { get }
            var top: AlgoliaContracts.API.V1.Clusters.Mapping.Top { get }
            var search: AlgoliaContracts.API.V1.Clusters.Mapping.Search { get }
            var pending: AlgoliaContracts.API.V1.Clusters.Mapping.Pending { get }
            func list(
                _ query: AlgoliaContracts.API.V1.Clusters.Mapping.Request.ListQuery
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.ListHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.List>
            func create(
                _ headers: AlgoliaContracts.API.V1.Clusters.Mapping.Request.CreateHeaders,
                _ request: AlgoliaContracts.API.V1.Clusters.Mapping.Request.Create
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.CreateHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Create>
            func get(userId: String) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.GetHeaders, Algolia.UserId>
            func delete(
                userId: String
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Delete>
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Clusters.Mapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/clusters/mapping"
        HTTP.Query.form(AlgoliaContracts.API.V1.Clusters.Mapping.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.ListHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.List.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Clusters.Mapping.Reply.ListHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Clusters.Mapping.Reply.List.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/clusters/mapping"
        HTTP.Header.record(AlgoliaContracts.API.V1.Clusters.Mapping.Request.CreateHeaders.self)
        HTTP.Body.json(AlgoliaContracts.API.V1.Clusters.Mapping.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Create.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Clusters.Mapping.Reply.CreateHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Create.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("1/clusters/mapping/pending", "1/clusters/mapping/top")
        "1/clusters/mapping"
        \.userId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.UserId.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Clusters.Mapping.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.UserId.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/clusters/mapping"
        \.userId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Clusters.Mapping.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Delete.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Clusters.Mapping.Reply.DeleteHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Clusters.Mapping.Reply.Delete.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?

        public init(page: Int64? = nil, hitsPerPage: Int64? = nil) {
            self.page = page
            self.hitsPerPage = hitsPerPage
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAlgoliaUserId: String

        public init(xAlgoliaUserId: String) {
            self.xAlgoliaUserId = xAlgoliaUserId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var cluster: String

        public init(cluster: String) {
            self.cluster = cluster
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("userIDs")
        public var userIds: [Algolia.UserId]

        public init(userIds: [Algolia.UserId]) {
            self.userIds = userIds
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String

        public init(createdAt: String) {
            self.createdAt = createdAt
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("deletedAt")
        public var deletedAt: String

        public init(deletedAt: String) {
            self.deletedAt = deletedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply.ListHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Request.CreateHeaders {
    public static var names: [String] { ["X-Algolia-User-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAlgoliaUserId: values.xAlgoliaUserId)
    }

    public var values: Values { .init(xAlgoliaUserId: xAlgoliaUserId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Algolia-User-ID")
        public var xAlgoliaUserId: String

        public init(xAlgoliaUserId: String) {
            self.xAlgoliaUserId = xAlgoliaUserId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply.DeleteHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
