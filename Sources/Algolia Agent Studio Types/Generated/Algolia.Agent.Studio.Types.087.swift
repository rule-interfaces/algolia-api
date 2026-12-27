import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolMessageAGUI: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let role: Algolia.Agent.Studio.ToolMessageAGUI.Role
        public var content: String
        @Named("toolCallId")
        public var toolCallId: String
        public var error: String?
        @Named("encryptedValue")
        public var encryptedValue: String?

        public init(id: String, content: String, toolCallId: String, error: String? = nil, encryptedValue: String? = nil) {
            self.id = id
            self.content = content
            self.toolCallId = toolCallId
            self.error = error
            self.encryptedValue = encryptedValue
            self.role = .tool
        }

        private init(id: String, role: Algolia.Agent.Studio.ToolMessageAGUI.Role, content: String, toolCallId: String, error: String?, encryptedValue: String?) {
            self.id = id
            self.role = role
            self.content = content
            self.toolCallId = toolCallId
            self.error = error
            self.encryptedValue = encryptedValue
        }
    }
}

extension Algolia.Agent.Studio.ToolMessageAGUI.Role {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ToolMessageAGUI {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}
