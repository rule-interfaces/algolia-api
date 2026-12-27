import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("transformationID")
        public var transformationId: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(transformationId: String, updatedAt: String) {
            self.transformationId = transformationId
            self.updatedAt = updatedAt
        }
    }
}
