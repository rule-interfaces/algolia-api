public import Algolia_Ingestion_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaIngestionContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var search: AlgoliaIngestionContracts.API.V1.Tasks.Search { get }
            var enable: AlgoliaIngestionContracts.API.V1.Tasks.Enable { get }
            var disable: AlgoliaIngestionContracts.API.V1.Tasks.Disable { get }
            func list(_ query: AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V1.Tasks.Reply.List
            func create(_ request: AlgoliaIngestionContracts.API.V1.Tasks.Request.Create) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskCreateResponse
            func get(taskId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskV1
            func update(taskId: String, _ request: AlgoliaIngestionContracts.API.V1.Tasks.Request.Update) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse
            func delete(taskId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse
            func run(taskId: String, _ request: AlgoliaIngestionContracts.API.V1.Tasks.Request.Run) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.RunResponse
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V1.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/tasks"
        HTTP.Query.form(AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/tasks"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Tasks.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/tasks"
        \.taskId
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "1/tasks"
        \.taskId
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Tasks.Request.Update.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/tasks"
        \.taskId
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/tasks"
        \.taskId
        "run"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V1.Tasks.Request.Run.self)
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var action: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Action>?
        public var enabled: Bool?
        @Named("sourceID")
        public var sourceId: Algolia.Ingestion.Joined<String>?
        @Named("destinationID")
        public var destinationId: Algolia.Ingestion.Joined<String>?
        @Named("triggerType")
        public var triggerType: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.TriggerType>?
        public var sort: AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Sort?
        public var order: AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Order?

        public init(
            itemsPerPage: Int64? = nil,
            page: Int64? = nil,
            action: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Action>? = nil,
            enabled: Bool? = nil,
            sourceId: Algolia.Ingestion.Joined<String>? = nil,
            destinationId: Algolia.Ingestion.Joined<String>? = nil,
            triggerType: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.TriggerType>? = nil,
            sort: AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Sort? = nil,
            order: AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Order? = nil
        ) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.action = action
            self.enabled = enabled
            self.sourceId = sourceId
            self.destinationId = destinationId
            self.triggerType = triggerType
            self.sort = sort
            self.order = order
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sourceID")
        public var sourceId: String
        @Named("destinationID")
        public var destinationId: String
        public var trigger: Algolia.Ingestion.TaskCreateTrigger
        public var action: AlgoliaIngestionContracts.API.V1.Tasks.Request.Create.Action
        public var enabled: Bool?
        @Named("failureThreshold")
        public var failureThreshold: Int64?
        public var input: Algolia.Ingestion.TaskInput?
        public var cursor: String?

        public init(
            sourceId: String,
            destinationId: String,
            trigger: Algolia.Ingestion.TaskCreateTrigger,
            action: AlgoliaIngestionContracts.API.V1.Tasks.Request.Create.Action,
            enabled: Bool? = nil,
            failureThreshold: Int64? = nil,
            input: Algolia.Ingestion.TaskInput? = nil,
            cursor: String? = nil
        ) {
            self.sourceId = sourceId
            self.destinationId = destinationId
            self.trigger = trigger
            self.action = action
            self.enabled = enabled
            self.failureThreshold = failureThreshold
            self.input = input
            self.cursor = cursor
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("destinationID")
        public var destinationId: String?
        public var trigger: Algolia.Ingestion.TriggerUpdateInput?
        public var input: Algolia.Ingestion.TaskInput?
        public var enabled: Bool?
        @Named("failureThreshold")
        public var failureThreshold: Int64?

        public init(
            destinationId: String? = nil,
            trigger: Algolia.Ingestion.TriggerUpdateInput? = nil,
            input: Algolia.Ingestion.TaskInput? = nil,
            enabled: Bool? = nil,
            failureThreshold: Int64? = nil
        ) {
            self.destinationId = destinationId
            self.trigger = trigger
            self.input = input
            self.enabled = enabled
            self.failureThreshold = failureThreshold
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("runMetadata")
        public var runMetadata: JSON?

        public init(runMetadata: JSON? = nil) {
            self.runMetadata = runMetadata
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks {
    public enum Reply {}
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var tasks: [Algolia.Ingestion.TaskV1]
        public var pagination: Algolia.Ingestion.Pagination

        public init(tasks: [Algolia.Ingestion.TaskV1], pagination: Algolia.Ingestion.Pagination) {
            self.tasks = tasks
            self.pagination = pagination
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Action {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.TriggerType {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery {
    public enum TriggerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case onDemand
        case schedule
        case subscription
        case streaming
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enabled
        case triggerType
        case action
        case updatedAt
        case createdAt
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "replace": .replace
            case "save": .save
            case "partial": .partial
            case "partialNoCreate": .partialNoCreate
            case "append": .append
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .replace: "replace"
        case .save: "save"
        case .partial: "partial"
        case .partialNoCreate: "partialNoCreate"
        case .append: "append"
        case .other(let value): value
        }
    }
}

extension AlgoliaIngestionContracts.API.V1.Tasks.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
        case other(String)
    }
}
