import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("sourceID")
        public var sourceId: String
        public var name: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(sourceId: String, name: String, updatedAt: String) {
            self.sourceId = sourceId
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}
