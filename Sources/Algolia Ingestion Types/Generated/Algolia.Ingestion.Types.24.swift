import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskCreateResponse: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: String
        @Named("createdAt")
        public var createdAt: String

        public init(taskId: String, createdAt: String) {
            self.taskId = taskId
            self.createdAt = createdAt
        }
    }
}
