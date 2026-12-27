import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantMessageAGUI: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let role: Algolia.Agent.Studio.AssistantMessageAGUI.Role
        public var content: String?
        public var name: String?
        @Named("toolCalls")
        public var toolCalls: [Algolia.Agent.Studio.ToolCallAGUI]?
        @Named("encryptedContent")
        public var encryptedContent: String?
        public var parts: [Algolia.Agent.Studio.MessagePartAssistantMessageAGUI]?
        @Named("createdAt")
        public var createdAt: String?

        public init(
            id: String,
            content: String? = nil,
            name: String? = nil,
            toolCalls: [Algolia.Agent.Studio.ToolCallAGUI]? = nil,
            encryptedContent: String? = nil,
            parts: [Algolia.Agent.Studio.MessagePartAssistantMessageAGUI]? = nil,
            createdAt: String? = nil
        ) {
            self.id = id
            self.content = content
            self.name = name
            self.toolCalls = toolCalls
            self.encryptedContent = encryptedContent
            self.parts = parts
            self.createdAt = createdAt
            self.role = .assistant
        }

        private init(
            id: String,
            role: Algolia.Agent.Studio.AssistantMessageAGUI.Role,
            content: String?,
            name: String?,
            toolCalls: [Algolia.Agent.Studio.ToolCallAGUI]?,
            encryptedContent: String?,
            parts: [Algolia.Agent.Studio.MessagePartAssistantMessageAGUI]?,
            createdAt: String?
        ) {
            self.id = id
            self.role = role
            self.content = content
            self.name = name
            self.toolCalls = toolCalls
            self.encryptedContent = encryptedContent
            self.parts = parts
            self.createdAt = createdAt
        }
    }
}

extension Algolia.Agent.Studio.AssistantMessageAGUI.Role {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.AssistantMessageAGUI {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}
