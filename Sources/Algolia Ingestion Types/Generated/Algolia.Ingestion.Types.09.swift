import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteResponse: Hashable, Sendable, JSON.Coded {
        @Named("deletedAt")
        public var deletedAt: String

        public init(deletedAt: String) {
            self.deletedAt = deletedAt
        }
    }
}
