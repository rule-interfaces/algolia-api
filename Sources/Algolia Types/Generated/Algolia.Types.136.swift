import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchedIndexAbTestTarget: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String

        public init(indexName: String) {
            self.indexName = indexName
        }
    }
}
