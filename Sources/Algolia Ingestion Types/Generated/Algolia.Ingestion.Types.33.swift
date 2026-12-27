import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        @Named("eventID")
        public var eventId: String
        @Named("runID")
        public var runId: String
        public var type: Algolia.Ingestion.Event.TypeValue
        @Named("batchSize")
        public var batchSize: Int64
        @Named("publishedAt")
        public var publishedAt: String
        public var status: Algolia.Ingestion.Event.Status?
        public var data: JSON?

        public init(eventId: String, runId: String, type: Algolia.Ingestion.Event.TypeValue, batchSize: Int64, publishedAt: String, status: Algolia.Ingestion.Event.Status? = nil, data: JSON? = nil) {
            self.eventId = eventId
            self.runId = runId
            self.type = type
            self.batchSize = batchSize
            self.publishedAt = publishedAt
            self.status = status
            self.data = data
        }
    }
}

extension Algolia.Ingestion.Event.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "started": .started
            case "retried": .retried
            case "failed": .failed
            case "succeeded": .succeeded
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .started: "started"
        case .retried: "retried"
        case .failed: "failed"
        case .succeeded: "succeeded"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.Event.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fetch": .fetch
            case "record": .record
            case "log": .log
            case "transform": .transform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fetch: "fetch"
        case .record: "record"
        case .log: "log"
        case .transform: "transform"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.Event {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case started
        case retried
        case failed
        case succeeded
        case critical
        case other(String)
    }
}

extension Algolia.Ingestion.Event {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fetch
        case record
        case log
        case transform
        case other(String)
    }
}
