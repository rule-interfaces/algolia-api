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
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.CreateHeaders, AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.Create>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.All.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/indexes/*/batch"
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.CreateHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.Create.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.CreateHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.Create.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var requests: [AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests]

        public init(requests: [AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests]) {
            self.requests = requests
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: [String: Int64]
        @Named("objectIDs")
        public var objectIds: [String]

        public init(taskId: [String: Int64], objectIds: [String]) {
            self.taskId = taskId
            self.objectIds = objectIds
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addObject": .addObject
            case "updateObject": .updateObject
            case "partialUpdateObject": .partialUpdateObject
            case "partialUpdateObjectNoCreate": .partialUpdateObjectNoCreate
            case "deleteObject": .deleteObject
            case "delete": .delete
            case "clear": .clear
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addObject: "addObject"
        case .updateObject: "updateObject"
        case .partialUpdateObject: "partialUpdateObject"
        case .partialUpdateObjectNoCreate: "partialUpdateObjectNoCreate"
        case .deleteObject: "deleteObject"
        case .delete: "delete"
        case .clear: "clear"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addObject
        case updateObject
        case partialUpdateObject
        case partialUpdateObjectNoCreate
        case deleteObject
        case delete
        case clear
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var action: AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests.Action
        @Named("indexName")
        public var indexName: String
        public var body: JSON?

        public init(action: AlgoliaContracts.API.V1.Indexes.All.Batch.Request.Create.Requests.Action, indexName: String, body: JSON? = nil) {
            self.action = action
            self.indexName = indexName
            self.body = body
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.CreateHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.All.Batch.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
