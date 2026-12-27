import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceCSV: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("uniqueIDColumn")
        public var uniqueIdColumn: String?
        public var mapping: [String: Algolia.Ingestion.SourceCSV.Mapping]?
        public var method: Algolia.Ingestion.SourceCSV.Method?
        public var delimiter: String?

        public init(
            url: String,
            uniqueIdColumn: String? = nil,
            mapping: [String: Algolia.Ingestion.SourceCSV.Mapping]? = nil,
            method: Algolia.Ingestion.SourceCSV.Method? = nil,
            delimiter: String? = nil
        ) {
            self.url = url
            self.uniqueIdColumn = uniqueIdColumn
            self.mapping = mapping
            self.method = method
            self.delimiter = delimiter
        }
    }
}

extension Algolia.Ingestion.SourceCSV.Mapping {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "integer": .integer
            case "float": .float
            case "boolean": .boolean
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .integer: "integer"
        case .float: "float"
        case .boolean: "boolean"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.SourceCSV.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.SourceCSV {
    public enum Mapping: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case integer
        case float
        case boolean
        case json
        case other(String)
    }
}

extension Algolia.Ingestion.SourceCSV {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
