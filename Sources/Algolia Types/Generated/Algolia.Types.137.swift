import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchedIndexAbTestVariant: Hashable, Sendable, JSON.Coded {
        public var percentage: Int64
        @Named("indexName")
        public var indexName: String?
        @Named("customSearchParameters")
        public var customSearchParameters: String?
        public var payload: JSON?

        public init(percentage: Int64, indexName: String? = nil, customSearchParameters: String? = nil, payload: JSON? = nil) {
            self.percentage = percentage
            self.indexName = indexName
            self.customSearchParameters = customSearchParameters
            self.payload = payload
        }
    }
}
