import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Task: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: String
        @Named("sourceID")
        public var sourceId: String
        @Named("destinationID")
        public var destinationId: String
        public var enabled: Bool
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var cron: String?
        @Named("lastRun")
        public var lastRun: String?
        @Named("nextRun")
        public var nextRun: String?
        public var owner: String?
        public var input: Algolia.Ingestion.TaskInput?
        @Named("failureThreshold")
        public var failureThreshold: Int64?
        public var action: Algolia.Ingestion.Task.Action?
        @Named("subscriptionAction")
        public var subscriptionAction: Algolia.Ingestion.Task.SubscriptionAction?
        public var cursor: String?
        public var notifications: Algolia.Ingestion.Notifications?
        public var policies: Algolia.Ingestion.Policies?

        public init(
            taskId: String,
            sourceId: String,
            destinationId: String,
            enabled: Bool,
            createdAt: String,
            updatedAt: String,
            cron: String? = nil,
            lastRun: String? = nil,
            nextRun: String? = nil,
            owner: String? = nil,
            input: Algolia.Ingestion.TaskInput? = nil,
            failureThreshold: Int64? = nil,
            action: Algolia.Ingestion.Task.Action? = nil,
            subscriptionAction: Algolia.Ingestion.Task.SubscriptionAction? = nil,
            cursor: String? = nil,
            notifications: Algolia.Ingestion.Notifications? = nil,
            policies: Algolia.Ingestion.Policies? = nil
        ) {
            self.taskId = taskId
            self.sourceId = sourceId
            self.destinationId = destinationId
            self.enabled = enabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.cron = cron
            self.lastRun = lastRun
            self.nextRun = nextRun
            self.owner = owner
            self.input = input
            self.failureThreshold = failureThreshold
            self.action = action
            self.subscriptionAction = subscriptionAction
            self.cursor = cursor
            self.notifications = notifications
            self.policies = policies
        }
    }
}

extension Algolia.Ingestion.Task.Action {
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

extension Algolia.Ingestion.Task.SubscriptionAction {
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

extension Algolia.Ingestion.Task {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
        case other(String)
    }
}

extension Algolia.Ingestion.Task {
    public enum SubscriptionAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case replace
        case save
        case partial
        case partialNoCreate
        case append
        case other(String)
    }
}
