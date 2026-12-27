import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DockerStreams: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("syncMode")
        public var syncMode: Algolia.Ingestion.DockerStreams.SyncMode
        public var properties: [String]?

        public init(name: String, syncMode: Algolia.Ingestion.DockerStreams.SyncMode, properties: [String]? = nil) {
            self.name = name
            self.syncMode = syncMode
            self.properties = properties
        }
    }
}

extension Algolia.Ingestion.DockerStreams.SyncMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incremental": .incremental
            case "fullTable": .fullTable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incremental: "incremental"
        case .fullTable: "fullTable"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.DockerStreams {
    public enum SyncMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incremental
        case fullTable
        case other(String)
    }
}
