import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryRecord: Hashable, Sendable, JSON.Coded {
        public var text: String
        @Named("rawExtract")
        public var rawExtract: String
        @Named("memoryType")
        public var memoryType: Algolia.Agent.Studio.MemoryRecord.MemoryType?
        public var episode: Algolia.Agent.Studio.Episode?
        public var keywords: [String]?
        public var topics: [String]?
        @Named("_tags")
        public var tags: [String]?
        @Named("recallTriggers")
        public var recallTriggers: [String]?
        @Named("objectID")
        public var objectId: String?
        @Named("appId")
        public var appId: String?
        @Named("agentIDs")
        public var agentIds: [String]?
        @Named("userID")
        public var userId: String?
        @Named("createdAt")
        public var createdAt: Int64?
        @Named("updatedAt")
        public var updatedAt: Int64?

        public init(
            text: String,
            rawExtract: String,
            memoryType: Algolia.Agent.Studio.MemoryRecord.MemoryType? = nil,
            episode: Algolia.Agent.Studio.Episode? = nil,
            keywords: [String]? = nil,
            topics: [String]? = nil,
            tags: [String]? = nil,
            recallTriggers: [String]? = nil,
            objectId: String? = nil,
            appId: String? = nil,
            agentIds: [String]? = nil,
            userId: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.text = text
            self.rawExtract = rawExtract
            self.memoryType = memoryType
            self.episode = episode
            self.keywords = keywords
            self.topics = topics
            self.tags = tags
            self.recallTriggers = recallTriggers
            self.objectId = objectId
            self.appId = appId
            self.agentIds = agentIds
            self.userId = userId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Algolia.Agent.Studio.MemoryRecord.MemoryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "semantic": .semantic
            case "episodic": .episodic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .semantic: "semantic"
        case .episodic: "episodic"
        case .other(let value): value
        }
    }
}

extension Algolia.Agent.Studio.MemoryRecord {
    public enum MemoryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case semantic
        case episodic
        case other(String)
    }
}
