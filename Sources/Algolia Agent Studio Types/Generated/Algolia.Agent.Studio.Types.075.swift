import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolCallPart: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Agent.Studio.ToolCallPart.TypeValue
        @Named("toolCallId")
        public var toolCallId: String
        @Named("toolName")
        public var toolName: String
        public var args: JSON
        @Named("rawArgs")
        public var rawArgs: JSON?
        @Named("requiresApproval")
        public var requiresApproval: Bool?
        @Named("providerOptions")
        public var providerOptions: JSON?

        public init(toolCallId: String, toolName: String, args: JSON, rawArgs: JSON? = nil, requiresApproval: Bool? = nil, providerOptions: JSON? = nil) {
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.args = args
            self.rawArgs = rawArgs
            self.requiresApproval = requiresApproval
            self.providerOptions = providerOptions
            self.type = .toolCall
        }

        private init(type: Algolia.Agent.Studio.ToolCallPart.TypeValue, toolCallId: String, toolName: String, args: JSON, rawArgs: JSON?, requiresApproval: Bool?, providerOptions: JSON?) {
            self.type = type
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.args = args
            self.rawArgs = rawArgs
            self.requiresApproval = requiresApproval
            self.providerOptions = providerOptions
        }
    }
}

extension Algolia.Agent.Studio.ToolCallPart.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ToolCallPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolCall = "tool-call"
    }
}
