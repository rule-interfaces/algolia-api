import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolPartV5: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("toolCallId")
        public var toolCallId: String
        public var state: Algolia.Agent.Studio.ToolPartV5.State?
        public var input: JSON?
        @Named("rawInput")
        public var rawInput: JSON?
        public var output: JSON?
        @Named("outputMetadata")
        public var outputMetadata: JSON?
        @Named("errorText")
        public var errorText: String?
        public var terminal: Bool?
        @Named("providerOptions")
        public var providerOptions: JSON?
        @Named("requiresApproval")
        public var requiresApproval: Bool?
        public var description: String?
        @Named("argsHash")
        public var argsHash: String?

        public init(
            type: String,
            toolCallId: String,
            state: Algolia.Agent.Studio.ToolPartV5.State? = nil,
            input: JSON? = nil,
            rawInput: JSON? = nil,
            output: JSON? = nil,
            outputMetadata: JSON? = nil,
            errorText: String? = nil,
            terminal: Bool? = nil,
            providerOptions: JSON? = nil,
            requiresApproval: Bool? = nil,
            description: String? = nil,
            argsHash: String? = nil
        ) {
            self.type = type
            self.toolCallId = toolCallId
            self.state = state
            self.input = input
            self.rawInput = rawInput
            self.output = output
            self.outputMetadata = outputMetadata
            self.errorText = errorText
            self.terminal = terminal
            self.providerOptions = providerOptions
            self.requiresApproval = requiresApproval
            self.description = description
            self.argsHash = argsHash
        }
    }
}

extension Algolia.Agent.Studio.ToolPartV5.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "input-streaming": .inputStreaming
            case "input-available": .inputAvailable
            case "output-available": .outputAvailable
            case "output-error": .outputError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inputStreaming: "input-streaming"
        case .inputAvailable: "input-available"
        case .outputAvailable: "output-available"
        case .outputError: "output-error"
        case .other(let value): value
        }
    }
}

extension Algolia.Agent.Studio.ToolPartV5 {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inputStreaming
        case inputAvailable
        case outputAvailable
        case outputError
        case other(String)
    }
}
