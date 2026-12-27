import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideToolConfig: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Algolia.Agent.Studio.ClientSideToolConfig.TypeValue
        public var description: String
        @Named("inputSchema")
        public var inputSchema: Algolia.Agent.Studio.ClientToolsArgsSchema
        @Named("isTerminal")
        public var isTerminal: Bool?

        public init(name: String, description: String, inputSchema: Algolia.Agent.Studio.ClientToolsArgsSchema, isTerminal: Bool? = nil) {
            self.name = name
            self.description = description
            self.inputSchema = inputSchema
            self.isTerminal = isTerminal
            self.type = .clientSide
        }

        private init(name: String, type: Algolia.Agent.Studio.ClientSideToolConfig.TypeValue, description: String, inputSchema: Algolia.Agent.Studio.ClientToolsArgsSchema, isTerminal: Bool?) {
            self.name = name
            self.type = type
            self.description = description
            self.inputSchema = inputSchema
            self.isTerminal = isTerminal
        }
    }
}

extension Algolia.Agent.Studio.ClientSideToolConfig.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ClientSideToolConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientSide = "client_side"
    }
}
