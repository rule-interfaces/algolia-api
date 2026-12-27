import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceGA4BigQueryExport: Hashable, Sendable, JSON.Coded {
        @Named("projectID")
        public var projectId: String
        @Named("datasetID")
        public var datasetId: String
        @Named("tablePrefix")
        public var tablePrefix: String

        public init(projectId: String, datasetId: String, tablePrefix: String) {
            self.projectId = projectId
            self.datasetId = datasetId
            self.tablePrefix = tablePrefix
        }
    }
}
