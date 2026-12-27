import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolApprovalRequestPart: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Agent.Studio.ToolApprovalRequestPart.TypeValue
        @Named("toolCallId")
        public var toolCallId: String
        @Named("toolName")
        public var toolName: String
        public var args: JSON
        public var description: String?
        @Named("providerOptions")
        public var providerOptions: JSON?
        @Named("argsHash")
        public var argsHash: String?
        @Named("appId")
        public var appId: String?
        @Named("conversationId")
        public var conversationId: String?

        public init(
            toolCallId: String,
            toolName: String,
            args: JSON,
            description: String? = nil,
            providerOptions: JSON? = nil,
            argsHash: String? = nil,
            appId: String? = nil,
            conversationId: String? = nil
        ) {
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.args = args
            self.description = description
            self.providerOptions = providerOptions
            self.argsHash = argsHash
            self.appId = appId
            self.conversationId = conversationId
            self.type = .toolApprovalRequest
        }

        private init(
            type: Algolia.Agent.Studio.ToolApprovalRequestPart.TypeValue,
            toolCallId: String,
            toolName: String,
            args: JSON,
            description: String?,
            providerOptions: JSON?,
            argsHash: String?,
            appId: String?,
            conversationId: String?
        ) {
            self.type = type
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.args = args
            self.description = description
            self.providerOptions = providerOptions
            self.argsHash = argsHash
            self.appId = appId
            self.conversationId = conversationId
        }
    }
}

extension Algolia.Agent.Studio.ToolApprovalRequestPart.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ToolApprovalRequestPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolApprovalRequest = "tool-approval-request"
    }
}
