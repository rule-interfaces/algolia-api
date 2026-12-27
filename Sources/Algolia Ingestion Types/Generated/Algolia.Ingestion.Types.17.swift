import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceCreateResponse: Hashable, Sendable, JSON.Coded {
        @Named("sourceID")
        public var sourceId: String
        public var name: String
        @Named("createdAt")
        public var createdAt: String

        public init(sourceId: String, name: String, createdAt: String) {
            self.sourceId = sourceId
            self.name = name
            self.createdAt = createdAt
        }
    }
}
