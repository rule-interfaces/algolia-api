import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolInvocationV4: Hashable, Sendable, JSON.Coded {
        @Named("toolCallId")
        public var toolCallId: String
        @Named("toolName")
        public var toolName: String
        public var args: JSON?
        public var result: JSON?
        public var step: Int64?
        public var state: String?
        @Named("providerOptions")
        public var providerOptions: JSON?
        @Named("requiresApproval")
        public var requiresApproval: Bool?
        public var description: String?
        @Named("argsHash")
        public var argsHash: String?

        public init(
            toolCallId: String,
            toolName: String,
            args: JSON? = nil,
            result: JSON? = nil,
            step: Int64? = nil,
            state: String? = nil,
            providerOptions: JSON? = nil,
            requiresApproval: Bool? = nil,
            description: String? = nil,
            argsHash: String? = nil
        ) {
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.args = args
            self.result = result
            self.step = step
            self.state = state
            self.providerOptions = providerOptions
            self.requiresApproval = requiresApproval
            self.description = description
            self.argsHash = argsHash
        }
    }
}
