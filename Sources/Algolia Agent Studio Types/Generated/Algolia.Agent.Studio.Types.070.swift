import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantMessageV4: Hashable, Sendable, JSON.Coded {
        public let role: Algolia.Agent.Studio.AssistantMessageV4.Role
        public var content: String
        public var id: String?
        public var parts: [Algolia.Agent.Studio.AssistantPartV4]?
        @Named("toolInvocations")
        public var toolInvocations: [Algolia.Agent.Studio.ToolInvocationV4]?

        public init(content: String, id: String? = nil, parts: [Algolia.Agent.Studio.AssistantPartV4]? = nil, toolInvocations: [Algolia.Agent.Studio.ToolInvocationV4]? = nil) {
            self.content = content
            self.id = id
            self.parts = parts
            self.toolInvocations = toolInvocations
            self.role = .assistant
        }

        private init(
            role: Algolia.Agent.Studio.AssistantMessageV4.Role,
            content: String,
            id: String?,
            parts: [Algolia.Agent.Studio.AssistantPartV4]?,
            toolInvocations: [Algolia.Agent.Studio.ToolInvocationV4]?
        ) {
            self.role = role
            self.content = content
            self.id = id
            self.parts = parts
            self.toolInvocations = toolInvocations
        }
    }
}

extension Algolia.Agent.Studio.AssistantMessageV4.Role {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.AssistantMessageV4 {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}
