import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunResponse: Hashable, Sendable, JSON.Coded {
        @Named("runID")
        public var runId: String
        @Named("createdAt")
        public var createdAt: String

        public init(runId: String, createdAt: String) {
            self.runId = runId
            self.createdAt = createdAt
        }
    }
}
