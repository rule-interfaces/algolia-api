import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentWithVersionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var status: Algolia.Agent.Studio.AgentWithVersionResponse.Status
        public var instructions: String
        public var config: JSON
        @Named("createdAt")
        public var createdAt: String
        public var description: String?
        @Named("providerId")
        public var providerId: String?
        public var model: String?
        @Named("systemPrompt")
        public var systemPrompt: String?
        public var tools: [Algolia.Agent.Studio.ToolConfigOutput]?
        @Named("templateType")
        public var templateType: String?
        @Named("updatedAt")
        public var updatedAt: String?
        @Named("lastUsedAt")
        public var lastUsedAt: String?

        public init(
            id: String,
            name: String,
            status: Algolia.Agent.Studio.AgentWithVersionResponse.Status,
            instructions: String,
            config: JSON,
            createdAt: String,
            description: String? = nil,
            providerId: String? = nil,
            model: String? = nil,
            systemPrompt: String? = nil,
            tools: [Algolia.Agent.Studio.ToolConfigOutput]? = nil,
            templateType: String? = nil,
            updatedAt: String? = nil,
            lastUsedAt: String? = nil
        ) {
            self.id = id
            self.name = name
            self.status = status
            self.instructions = instructions
            self.config = config
            self.createdAt = createdAt
            self.description = description
            self.providerId = providerId
            self.model = model
            self.systemPrompt = systemPrompt
            self.tools = tools
            self.templateType = templateType
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension Algolia.Agent.Studio.AgentWithVersionResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "published": .published
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .published: "published"
        case .other(let value): value
        }
    }
}

extension Algolia.Agent.Studio.AgentWithVersionResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case other(String)
    }
}
