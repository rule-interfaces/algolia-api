import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Absent(Algolia.Agent.Studio.McpServerToolConfig.Transport.streamableHttp)
        public let transport: Algolia.Agent.Studio.McpServerToolConfig.Transport
        public var headers: [String: String]
        public var name: String
        public let type: Algolia.Agent.Studio.McpServerToolConfig.TypeValue
        public var id: String?
        @Named("allowedTools")
        public var allowedTools: [String: Algolia.Agent.Studio.ToolConfigOrBooleanUnion]?

        public init(url: String, headers: [String: String], name: String, id: String? = nil, allowedTools: [String: Algolia.Agent.Studio.ToolConfigOrBooleanUnion]? = nil) {
            self.url = url
            self.headers = headers
            self.name = name
            self.id = id
            self.allowedTools = allowedTools
            self.transport = .streamableHttp
            self.type = .mcpTools
        }

        private init(
            url: String,
            transport: Algolia.Agent.Studio.McpServerToolConfig.Transport,
            headers: [String: String],
            name: String,
            type: Algolia.Agent.Studio.McpServerToolConfig.TypeValue,
            id: String?,
            allowedTools: [String: Algolia.Agent.Studio.ToolConfigOrBooleanUnion]?
        ) {
            self.url = url
            self.transport = transport
            self.headers = headers
            self.name = name
            self.type = type
            self.id = id
            self.allowedTools = allowedTools
        }
    }
}

extension Algolia.Agent.Studio.McpServerToolConfig.Transport {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.McpServerToolConfig.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.McpServerToolConfig {
    public enum Transport: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case streamableHttp = "streamable_http"
    }
}

extension Algolia.Agent.Studio.McpServerToolConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpTools = "mcp_tools"
    }
}
