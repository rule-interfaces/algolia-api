import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningMessageAGUI: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let role: Algolia.Agent.Studio.ReasoningMessageAGUI.Role
        public var content: String
        @Named("encryptedValue")
        public var encryptedValue: String?

        public init(id: String, content: String, encryptedValue: String? = nil) {
            self.id = id
            self.content = content
            self.encryptedValue = encryptedValue
            self.role = .reasoning
        }

        private init(id: String, role: Algolia.Agent.Studio.ReasoningMessageAGUI.Role, content: String, encryptedValue: String?) {
            self.id = id
            self.role = role
            self.content = content
            self.encryptedValue = encryptedValue
        }
    }
}

extension Algolia.Agent.Studio.ReasoningMessageAGUI.Role {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ReasoningMessageAGUI {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}
