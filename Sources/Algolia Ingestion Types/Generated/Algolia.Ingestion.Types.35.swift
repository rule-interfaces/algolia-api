public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunListResponse: Hashable, Sendable, JSON.Coded {
        public var runs: [Algolia.Ingestion.Run]
        public var pagination: Algolia.Ingestion.Pagination
        public var window: Algolia.Ingestion.Window

        public init(runs: [Algolia.Ingestion.Run], pagination: Algolia.Ingestion.Pagination, window: Algolia.Ingestion.Window) {
            self.runs = runs
            self.pagination = pagination
            self.window = window
        }
    }
}
