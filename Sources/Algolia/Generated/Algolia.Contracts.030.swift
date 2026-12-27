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
    public struct Pending: Pending.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Request.GetQuery
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.GetHeaders, AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.Get>
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Pending: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/clusters/mapping/pending"
        HTTP.Query.form(AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.GetHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.Get.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.GetHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.Get.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Pending {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("getClusters")
        public var getClusters: Bool?

        public init(getClusters: Bool? = nil) {
            self.getClusters = getClusters
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Pending {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var pending: Bool
        public var clusters: [String: [String]]?

        public init(pending: Bool, clusters: [String: [String]]? = nil) {
            self.pending = pending
            self.clusters = clusters
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Mapping.Pending.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
