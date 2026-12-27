import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchResponse: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64
        @Named("objectIDs")
        public var objectIds: [String]

        public init(taskId: Int64, objectIds: [String]) {
            self.taskId = taskId
            self.objectIds = objectIds
        }
    }
}

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListIndicesResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Algolia.FetchedIndex]
        @Named("nbPages")
        public var nbPages: Int64?

        public init(items: [Algolia.FetchedIndex], nbPages: Int64? = nil) {
            self.items = items
            self.nbPages = nbPages
        }
    }
}
