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

extension AlgoliaContracts.API.V1.Indexes.Recommend {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var search: AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Search { get }
            var batch: AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Batch { get }
            func get(
                indexName: String,
                model: String,
                objectId: String
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.GetHeaders, Algolia.RecommendRule>
            func delete(
                indexName: String,
                model: String,
                objectId: String
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.Delete>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/indexes"
        \.indexName
        \.model
        "recommend/rules"
        \.objectId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.RecommendRule.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.RecommendRule.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/indexes"
        \.indexName
        \.model
        "recommend/rules"
        \.objectId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.Delete.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.Delete.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64
        @Named("deletedAt")
        public var deletedAt: String

        public init(taskId: Int64, deletedAt: String) {
            self.taskId = taskId
            self.deletedAt = deletedAt
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.DeleteHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Recommend.Rules.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
