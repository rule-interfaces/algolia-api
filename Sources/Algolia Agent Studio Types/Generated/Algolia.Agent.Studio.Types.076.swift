import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResultPart: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Agent.Studio.ToolResultPart.TypeValue
        @Named("toolCallId")
        public var toolCallId: String
        @Named("toolName")
        public var toolName: String
        public var output: Algolia.Agent.Studio.ToolResultOutput
        @Named("providerOptions")
        public var providerOptions: JSON?
        @Named("mcpConfigId")
        public var mcpConfigId: String?
        @Named("mcpConfigName")
        public var mcpConfigName: String?
        @Named("isTerminal")
        public var isTerminal: Bool?
        @Named("outputMetadata")
        public var outputMetadata: JSON?

        public init(
            toolCallId: String,
            toolName: String,
            output: Algolia.Agent.Studio.ToolResultOutput,
            providerOptions: JSON? = nil,
            mcpConfigId: String? = nil,
            mcpConfigName: String? = nil,
            isTerminal: Bool? = nil,
            outputMetadata: JSON? = nil
        ) {
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.output = output
            self.providerOptions = providerOptions
            self.mcpConfigId = mcpConfigId
            self.mcpConfigName = mcpConfigName
            self.isTerminal = isTerminal
            self.outputMetadata = outputMetadata
            self.type = .toolResult
        }

        private init(
            type: Algolia.Agent.Studio.ToolResultPart.TypeValue,
            toolCallId: String,
            toolName: String,
            output: Algolia.Agent.Studio.ToolResultOutput,
            providerOptions: JSON?,
            mcpConfigId: String?,
            mcpConfigName: String?,
            isTerminal: Bool?,
            outputMetadata: JSON?
        ) {
            self.type = type
            self.toolCallId = toolCallId
            self.toolName = toolName
            self.output = output
            self.providerOptions = providerOptions
            self.mcpConfigId = mcpConfigId
            self.mcpConfigName = mcpConfigName
            self.isTerminal = isTerminal
            self.outputMetadata = outputMetadata
        }
    }
}

extension Algolia.Agent.Studio.ToolResultPart.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ToolResultPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolResult = "tool-result"
    }
}
