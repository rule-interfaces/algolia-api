import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolCallResultPartAGUI: Hashable, Sendable, JSON.Coded {
        @Named("toolCallId")
        public var toolCallId: String
        public var state: String
        public let type: Algolia.Agent.Studio.ToolCallResultPartAGUI.TypeValue
        public var content: String
        public var error: String?

        public init(toolCallId: String, state: String, content: String, error: String? = nil) {
            self.toolCallId = toolCallId
            self.state = state
            self.content = content
            self.error = error
            self.type = .toolResult
        }

        private init(toolCallId: String, state: String, type: Algolia.Agent.Studio.ToolCallResultPartAGUI.TypeValue, content: String, error: String?) {
            self.toolCallId = toolCallId
            self.state = state
            self.type = type
            self.content = content
            self.error = error
        }
    }
}

extension Algolia.Agent.Studio.ToolCallResultPartAGUI.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ToolCallResultPartAGUI {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolResult = "tool-result"
    }
}
