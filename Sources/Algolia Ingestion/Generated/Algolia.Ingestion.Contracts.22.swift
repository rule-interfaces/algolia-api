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

extension AlgoliaIngestionContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var search: AlgoliaIngestionContracts.API.V2.Tasks.Search { get }
            var enable: AlgoliaIngestionContracts.API.V2.Tasks.Enable { get }
            var disable: AlgoliaIngestionContracts.API.V2.Tasks.Disable { get }
            func list(_ query: AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery) async throws(Algolia.Ingestion.Failure) -> AlgoliaIngestionContracts.API.V2.Tasks.Reply.List
            func create(_ request: AlgoliaIngestionContracts.API.V2.Tasks.Request.Create) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskCreateResponse
            func get(taskId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Task
            func replace(taskId: String, _ request: AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse
            func update(taskId: String, _ request: AlgoliaIngestionContracts.API.V2.Tasks.Request.Update) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.TaskUpdateResponse
            func delete(taskId: String) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.DeleteResponse
            func run(taskId: String, _ request: AlgoliaIngestionContracts.API.V2.Tasks.Request.Run) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.RunResponse
            func push(
                taskId: String,
                _ query: AlgoliaIngestionContracts.API.V2.Tasks.Request.PushQuery,
                _ request: AlgoliaIngestionContracts.API.V2.Tasks.Request.Push
            ) async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.WatchResponse
        }
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks: HTTP.Interface {}

extension AlgoliaIngestionContracts.API.V2.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tasks"
        HTTP.Query.form(AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.self)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/tasks"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.self)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/tasks"
        \.taskId
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/tasks"
        \.taskId
        HTTP.Body.json(AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.self)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "2/tasks"
        \.taskId
        HTTP.Body.json(AlgoliaIngestionContracts.API.V2.Tasks.Request.Update.self)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/tasks"
        \.taskId
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/tasks"
        \.taskId
        "run"
        HTTP.Body.json(AlgoliaIngestionContracts.API.V2.Tasks.Request.Run.self)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Push: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/tasks"
        \.taskId
        "push"
        HTTP.Query.form(AlgoliaIngestionContracts.API.V2.Tasks.Request.PushQuery.self)
        HTTP.Body.json(AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.self)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks {
    public enum Request {}
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var action: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Action>?
        public var enabled: Bool?
        @Named("sourceID")
        public var sourceId: Algolia.Ingestion.Joined<String>?
        @Named("sourceType")
        public var sourceType: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.SourceType>?
        @Named("destinationID")
        public var destinationId: Algolia.Ingestion.Joined<String>?
        @Named("triggerType")
        public var triggerType: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.TriggerType>?
        @Named("withEmailNotifications")
        public var withEmailNotifications: Bool?
        public var sort: AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Sort?
        public var order: AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Order?

        public init(
            itemsPerPage: Int64? = nil,
            page: Int64? = nil,
            action: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Action>? = nil,
            enabled: Bool? = nil,
            sourceId: Algolia.Ingestion.Joined<String>? = nil,
            sourceType: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.SourceType>? = nil,
            destinationId: Algolia.Ingestion.Joined<String>? = nil,
            triggerType: Algolia.Ingestion.Joined<AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.TriggerType>? = nil,
            withEmailNotifications: Bool? = nil,
            sort: AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Sort? = nil,
            order: AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Order? = nil
        ) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.action = action
            self.enabled = enabled
            self.sourceId = sourceId
            self.sourceType = sourceType
            self.destinationId = destinationId
            self.triggerType = triggerType
            self.withEmailNotifications = withEmailNotifications
            self.sort = sort
            self.order = order
        }
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sourceID")
        public var sourceId: String
        @Named("destinationID")
        public var destinationId: String
        public var action: AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.Action
        @Named("subscriptionAction")
        public var subscriptionAction: AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.SubscriptionAction?
        public var cron: String?
        public var enabled: Bool?
        @Named("failureThreshold")
        public var failureThreshold: Int64?
        public var input: Algolia.Ingestion.TaskInput?
        public var cursor: String?
        public var notifications: Algolia.Ingestion.Notifications?
        public var policies: Algolia.Ingestion.Policies?

        public init(
            sourceId: String,
            destinationId: String,
            action: AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.Action,
            subscriptionAction: AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.SubscriptionAction? = nil,
            cron: String? = nil,
            enabled: Bool? = nil,
            failureThreshold: Int64? = nil,
            input: Algolia.Ingestion.TaskInput? = nil,
            cursor: String? = nil,
            notifications: Algolia.Ingestion.Notifications? = nil,
            policies: Algolia.Ingestion.Policies? = nil
        ) {
            self.sourceId = sourceId
            self.destinationId = destinationId
            self.action = action
            self.subscriptionAction = subscriptionAction
            self.cron = cron
            self.enabled = enabled
            self.failureThreshold = failureThreshold
            self.input = input
            self.cursor = cursor
            self.notifications = notifications
            self.policies = policies
        }
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("destinationID")
        public var destinationId: String
        public var action: AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.Action
        @Named("subscriptionAction")
        public var subscriptionAction: AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.SubscriptionAction?
        public var cron: String?
        public var enabled: Bool?
        @Named("failureThreshold")
        public var failureThreshold: Int64?
        public var input: Algolia.Ingestion.TaskInput?
        public var cursor: String?
        public var notifications: Algolia.Ingestion.Notifications?
        public var policies: Algolia.Ingestion.Policies?

        public init(
            destinationId: String,
            action: AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.Action,
            subscriptionAction: AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.SubscriptionAction? = nil,
            cron: String? = nil,
            enabled: Bool? = nil,
            failureThreshold: Int64? = nil,
            input: Algolia.Ingestion.TaskInput? = nil,
            cursor: String? = nil,
            notifications: Algolia.Ingestion.Notifications? = nil,
            policies: Algolia.Ingestion.Policies? = nil
        ) {
            self.destinationId = destinationId
            self.action = action
            self.subscriptionAction = subscriptionAction
            self.cron = cron
            self.enabled = enabled
            self.failureThreshold = failureThreshold
            self.input = input
            self.cursor = cursor
            self.notifications = notifications
            self.policies = policies
        }
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("destinationID")
        public var destinationId: String?
        public var cron: String?
        public var input: Algolia.Ingestion.TaskInput?
        public var enabled: Bool?
        @Named("subscriptionAction")
        public var subscriptionAction: AlgoliaIngestionContracts.API.V2.Tasks.Request.Update.SubscriptionAction?
        @Named("failureThreshold")
        public var failureThreshold: Int64?
        public var notifications: Algolia.Ingestion.Notifications?
        public var policies: Algolia.Ingestion.Policies?

        public init(
            destinationId: String? = nil,
            cron: String? = nil,
            input: Algolia.Ingestion.TaskInput? = nil,
            enabled: Bool? = nil,
            subscriptionAction: AlgoliaIngestionContracts.API.V2.Tasks.Request.Update.SubscriptionAction? = nil,
            failureThreshold: Int64? = nil,
            notifications: Algolia.Ingestion.Notifications? = nil,
            policies: Algolia.Ingestion.Policies? = nil
        ) {
            self.destinationId = destinationId
            self.cron = cron
            self.input = input
            self.enabled = enabled
            self.subscriptionAction = subscriptionAction
            self.failureThreshold = failureThreshold
            self.notifications = notifications
            self.policies = policies
        }
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("runMetadata")
        public var runMetadata: JSON?

        public init(runMetadata: JSON? = nil) {
            self.runMetadata = runMetadata
        }
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PushQuery: Hashable, Sendable, Form.Coded {
        public var watch: Bool?

        public init(watch: Bool? = nil) {
            self.watch = watch
        }
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Push: Hashable, Sendable, JSON.Coded {
        public var action: AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.Action
        public var records: [AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.Records]

        public init(action: AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.Action, records: [AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.Records]) {
            self.action = action
            self.records = records
        }
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks {
    public enum Reply {}
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var tasks: [Algolia.Ingestion.Task]
        public var pagination: Algolia.Ingestion.Pagination

        public init(tasks: [Algolia.Ingestion.Task], pagination: Algolia.Ingestion.Pagination) {
            self.tasks = tasks
            self.pagination = pagination
        }
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Action {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.SourceType {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.TriggerType {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Sort {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery {
    public enum SourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case algoliaIndex
        case bigcommerce
        case bigquery
        case commercetools
        case csv
        case docker
        case ga4BigqueryExport
        case json
        case shopify
        case push
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery {
    public enum TriggerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case onDemand
        case schedule
        case subscription
        case streaming
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enabled
        case triggerType
        case action
        case updatedAt
        case createdAt
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.Action {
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

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Create.SubscriptionAction {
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

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
        case other(String)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Create {
    public enum SubscriptionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
        case other(String)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.Action {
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

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace.SubscriptionAction {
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

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
        case other(String)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Replace {
    public enum SubscriptionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
        case other(String)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Update.SubscriptionAction {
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

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Update {
    public enum SubscriptionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
        case other(String)
    }
}

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Push.Action {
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

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Push {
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

extension AlgoliaIngestionContracts.API.V2.Tasks.Request.Push {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        @Rest
        public var additional: [String: JSON]

        public init(objectId: String, additional: [String: JSON] = [:]) {
            self.objectId = objectId
            self.additional = additional
        }
    }
}
