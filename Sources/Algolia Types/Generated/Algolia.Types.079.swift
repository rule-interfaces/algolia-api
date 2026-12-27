import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchedIndex: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var entries: Int64
        @Named("dataSize")
        public var dataSize: Int64
        @Named("fileSize")
        public var fileSize: Int64
        @Named("lastBuildTimeS")
        public var lastBuildTimeS: Int64
        @Named("numberOfPendingTasks")
        public var numberOfPendingTasks: Int64
        @Named("pendingTask")
        public var pendingTask: Bool
        public var primary: String?
        public var replicas: [String]?
        public var virtual: Bool?
        @Named("abTest")
        public var abTest: Algolia.FetchedIndexAbTest?
        @Named("sourceABTest")
        public var sourceAbTest: String?

        public init(
            name: String,
            createdAt: String,
            updatedAt: String,
            entries: Int64,
            dataSize: Int64,
            fileSize: Int64,
            lastBuildTimeS: Int64,
            numberOfPendingTasks: Int64,
            pendingTask: Bool,
            primary: String? = nil,
            replicas: [String]? = nil,
            virtual: Bool? = nil,
            abTest: Algolia.FetchedIndexAbTest? = nil,
            sourceAbTest: String? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.entries = entries
            self.dataSize = dataSize
            self.fileSize = fileSize
            self.lastBuildTimeS = lastBuildTimeS
            self.numberOfPendingTasks = numberOfPendingTasks
            self.pendingTask = pendingTask
            self.primary = primary
            self.replicas = replicas
            self.virtual = virtual
            self.abTest = abTest
            self.sourceAbTest = sourceAbTest
        }
    }
}
