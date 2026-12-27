import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceBigQuery: Hashable, Sendable, JSON.Coded {
        @Named("projectID")
        public var projectId: String
        @Named("datasetID")
        public var datasetId: String
        @Named("dataType")
        public var dataType: Algolia.Ingestion.SourceBigQuery.DataType?
        public var table: String?
        @Named("tablePrefix")
        public var tablePrefix: String?
        @Named("customSQLRequest")
        public var customSqlRequest: String?
        @Named("uniqueIDColumn")
        public var uniqueIdColumn: String?

        public init(
            projectId: String,
            datasetId: String,
            dataType: Algolia.Ingestion.SourceBigQuery.DataType? = nil,
            table: String? = nil,
            tablePrefix: String? = nil,
            customSqlRequest: String? = nil,
            uniqueIdColumn: String? = nil
        ) {
            self.projectId = projectId
            self.datasetId = datasetId
            self.dataType = dataType
            self.table = table
            self.tablePrefix = tablePrefix
            self.customSqlRequest = customSqlRequest
            self.uniqueIdColumn = uniqueIdColumn
        }
    }
}

extension Algolia.Ingestion.SourceBigQuery.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ga4": .ga4
            case "ga360": .ga360
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ga4: "ga4"
        case .ga360: "ga360"
        case .other(let value): value
        }
    }
}

extension Algolia.Ingestion.SourceBigQuery {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ga4
        case ga360
        case other(String)
    }
}
