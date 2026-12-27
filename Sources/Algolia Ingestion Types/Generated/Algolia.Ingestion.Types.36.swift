import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("runID")
        public var runId: String
        @Named("appID")
        public var appId: String
        @Named("taskID")
        public var taskId: String
        public var status: Algolia.Ingestion.Run.Status
        public var type: Algolia.Ingestion.Run.TypeValue
        @Named("createdAt")
        public var createdAt: String
        public var progress: Algolia.Ingestion.Run.Progress?
        public var outcome: Algolia.Ingestion.Run.Outcome?
        @Named("failureThreshold")
        public var failureThreshold: Int64?
        public var reason: String?
        @Named("reasonCode")
        public var reasonCode: Algolia.Ingestion.Run.ReasonCode?
        @Named("startedAt")
        public var startedAt: String?
        @Named("finishedAt")
        public var finishedAt: String?

        public init(
            runId: String,
            appId: String,
            taskId: String,
            status: Algolia.Ingestion.Run.Status,
            type: Algolia.Ingestion.Run.TypeValue,
            createdAt: String,
            progress: Algolia.Ingestion.Run.Progress? = nil,
            outcome: Algolia.Ingestion.Run.Outcome? = nil,
            failureThreshold: Int64? = nil,
            reason: String? = nil,
            reasonCode: Algolia.Ingestion.Run.ReasonCode? = nil,
            startedAt: String? = nil,
            finishedAt: String? = nil
        ) {
            self.runId = runId
            self.appId = appId
            self.taskId = taskId
            self.status = status
            self.type = type
            self.createdAt = createdAt
            self.progress = progress
            self.outcome = outcome
            self.failureThreshold = failureThreshold
            self.reason = reason
            self.reasonCode = reasonCode
            self.startedAt = startedAt
            self.finishedAt = finishedAt
        }
    }
}

extension Algolia.Ingestion.Run.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "started": .started
            case "finished": .finished
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .started: "started"
        case .finished: "finished"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.Run.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.Run.ReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "cancelled": .cancelled
            case "critical": .critical
            case "no_events": .noEvents
            case "too_many_errors": .tooManyErrors
            case "lacking_events": .lackingEvents
            case "ok": .ok
            case "blocking": .blocking
            case "idle": .idle
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .cancelled: "cancelled"
        case .critical: "critical"
        case .noEvents: "no_events"
        case .tooManyErrors: "too_many_errors"
        case .lackingEvents: "lacking_events"
        case .ok: "ok"
        case .blocking: "blocking"
        case .idle: "idle"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.Run.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reindex": .reindex
            case "update": .update
            case "discover": .discover
            case "validate": .validate
            case "push": .push
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reindex: "reindex"
        case .update: "update"
        case .discover: "discover"
        case .validate: "validate"
        case .push: "push"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.Run {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case started
        case finished
        case skipped
        case other(String)
    }
}

extension Algolia.Ingestion.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Progress: Hashable, Sendable, JSON.Coded {
        @Named("expectedNbOfEvents")
        public var expectedNbOfEvents: Int64
        @Named("receivedNbOfEvents")
        public var receivedNbOfEvents: Int64

        public init(expectedNbOfEvents: Int64, receivedNbOfEvents: Int64) {
            self.expectedNbOfEvents = expectedNbOfEvents
            self.receivedNbOfEvents = receivedNbOfEvents
        }
    }
}

extension Algolia.Ingestion.Run {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case other(String)
    }
}

extension Algolia.Ingestion.Run {
    public enum ReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case cancelled
        case critical
        case noEvents
        case tooManyErrors
        case lackingEvents
        case ok
        case blocking
        case idle
        case other(String)
    }
}

extension Algolia.Ingestion.Run {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reindex
        case update
        case discover
        case validate
        case push
        case other(String)
    }
}
