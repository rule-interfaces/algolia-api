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

extension AlgoliaContracts.API.V1.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func get(
                indexName: String,
                taskId: Int64
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameTaskIdHeaders, Algolia.GetTaskResponse>
            func get(
                indexName: String,
                model: String,
                taskId: Int64
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModelHeaders, AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Task: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.Task.GetIndexNameTaskId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/indexes"
        \.indexName
        "task"
        \.taskId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameTaskIdHeaders>, HTTP.Reply.JSON<Algolia.GetTaskResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameTaskIdHeaders.self), HTTP.Reply.JSON(Algolia.GetTaskResponse.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Task.GetIndexNameModel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/indexes"
        \.indexName
        \.model
        "task"
        \.taskId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModelHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModelHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.Task {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.Task.Reply {
    public struct GetIndexNameTaskIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Task.Reply {
    public struct GetIndexNameModelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Task.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndexNameModel: Hashable, Sendable, JSON.Coded {
        public var status: AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel.Status

        public init(status: AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel.Status) {
            self.status = status
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameTaskIdHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameTaskIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModelHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "published": .published
            case "notPublished": .notPublished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .published: "published"
        case .notPublished: "notPublished"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Task.Reply.GetIndexNameModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case published
        case notPublished
        case other(String)
    }
}
