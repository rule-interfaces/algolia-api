import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ABTestResponse: Hashable, Sendable, JSON.Coded {
        public var index: String
        @Named("abTestID")
        public var abTestId: Int64
        @Named("taskID")
        public var taskId: Int64

        public init(index: String, abTestId: Int64, taskId: Int64) {
            self.index = index
            self.abTestId = abTestId
            self.taskId = taskId
        }
    }
}
