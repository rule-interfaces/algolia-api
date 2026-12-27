import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationCreateResponse: Hashable, Sendable, JSON.Coded {
        @Named("transformationID")
        public var transformationId: String
        @Named("createdAt")
        public var createdAt: String

        public init(transformationId: String, createdAt: String) {
            self.transformationId = transformationId
            self.createdAt = createdAt
        }
    }
}
