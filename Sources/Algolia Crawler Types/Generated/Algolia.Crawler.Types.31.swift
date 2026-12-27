import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WithConfiguration: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var running: Bool
        public var reindexing: Bool
        public var blocked: Bool
        public var config: Algolia.Crawler.Configuration
        @Named("blockingError")
        public var blockingError: String?
        @Named("blockingTaskId")
        public var blockingTaskId: String?
        @Named("lastReindexStartAt")
        public var lastReindexStartAt: String?
        @Named("lastReindexEndedAt")
        public var lastReindexEndedAt: String?

        public init(
            name: String,
            createdAt: String,
            updatedAt: String,
            running: Bool,
            reindexing: Bool,
            blocked: Bool,
            config: Algolia.Crawler.Configuration,
            blockingError: String? = nil,
            blockingTaskId: String? = nil,
            lastReindexStartAt: String? = nil,
            lastReindexEndedAt: String? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.running = running
            self.reindexing = reindexing
            self.blocked = blocked
            self.config = config
            self.blockingError = blockingError
            self.blockingTaskId = blockingTaskId
            self.lastReindexStartAt = lastReindexStartAt
            self.lastReindexEndedAt = lastReindexEndedAt
        }
    }
}
