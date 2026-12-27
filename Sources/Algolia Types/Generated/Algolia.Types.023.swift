import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendUpdatedAtResponse: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64
        @Named("updatedAt")
        public var updatedAt: String

        public init(taskId: Int64, updatedAt: String) {
            self.taskId = taskId
            self.updatedAt = updatedAt
        }
    }
}
