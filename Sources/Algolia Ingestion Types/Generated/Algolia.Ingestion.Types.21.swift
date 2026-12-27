import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(taskId: String, updatedAt: String) {
            self.taskId = taskId
            self.updatedAt = updatedAt
        }
    }
}
