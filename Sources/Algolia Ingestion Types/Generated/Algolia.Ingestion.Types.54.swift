import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceJSON: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("uniqueIDColumn")
        public var uniqueIdColumn: String?
        public var method: Algolia.Ingestion.SourceJSON.Method?

        public init(url: String, uniqueIdColumn: String? = nil, method: Algolia.Ingestion.SourceJSON.Method? = nil) {
            self.url = url
            self.uniqueIdColumn = uniqueIdColumn
            self.method = method
        }
    }
}

extension Algolia.Ingestion.SourceJSON.Method {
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

extension Algolia.Ingestion.SourceJSON {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
