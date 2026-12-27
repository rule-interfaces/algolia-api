import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceAlgoliaIndex: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public var filters: String?

        public init(indexName: String, filters: String? = nil) {
            self.indexName = indexName
            self.filters = filters
        }
    }
}
