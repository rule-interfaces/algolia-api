import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskV1: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: String
        @Named("sourceID")
        public var sourceId: String
        @Named("destinationID")
        public var destinationId: String
        public var trigger: Algolia.Ingestion.Trigger
        public var enabled: Bool
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var input: Algolia.Ingestion.TaskInput?
        @Named("failureThreshold")
        public var failureThreshold: Int64?
        public var action: Algolia.Ingestion.TaskV1.Action?
        public var cursor: String?
        public var notifications: Algolia.Ingestion.Notifications?
        public var policies: Algolia.Ingestion.Policies?

        public init(
            taskId: String,
            sourceId: String,
            destinationId: String,
            trigger: Algolia.Ingestion.Trigger,
            enabled: Bool,
            createdAt: String,
            updatedAt: String,
            input: Algolia.Ingestion.TaskInput? = nil,
            failureThreshold: Int64? = nil,
            action: Algolia.Ingestion.TaskV1.Action? = nil,
            cursor: String? = nil,
            notifications: Algolia.Ingestion.Notifications? = nil,
            policies: Algolia.Ingestion.Policies? = nil
        ) {
            self.taskId = taskId
            self.sourceId = sourceId
            self.destinationId = destinationId
            self.trigger = trigger
            self.enabled = enabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.input = input
            self.failureThreshold = failureThreshold
            self.action = action
            self.cursor = cursor
            self.notifications = notifications
            self.policies = policies
        }
    }
}

extension Algolia.Ingestion.TaskV1.Action {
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

extension Algolia.Ingestion.TaskV1 {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
        case other(String)
    }
}
