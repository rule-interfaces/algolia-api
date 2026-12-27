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

extension AlgoliaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clusters: Clusters.Interface, Sendable {
        public protocol Interface {
            var mapping: AlgoliaContracts.API.V1.Clusters.Mapping { get }
            func list() async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Clusters.Reply.ListHeaders, AlgoliaContracts.API.V1.Clusters.Reply.List>
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Clusters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/clusters"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Clusters.Reply.ListHeaders>, HTTP.Reply.JSON<AlgoliaContracts.API.V1.Clusters.Reply.List.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Clusters.Reply.ListHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Clusters.Reply.List.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Clusters {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Clusters.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("topUsers")
        public var topUsers: [String]

        public init(topUsers: [String]) {
            self.topUsers = topUsers
        }
    }
}

extension AlgoliaContracts.API.V1.Clusters.Reply.ListHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Clusters.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
