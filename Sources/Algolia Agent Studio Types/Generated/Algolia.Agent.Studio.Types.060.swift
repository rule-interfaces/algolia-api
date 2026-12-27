public import JSON

extension Algolia.Agent.Studio {
    public enum ToolConfigOrBooleanUnion: Hashable, Sendable, JSON.Coded {
        indirect case mcpToolConfig(Algolia.Agent.Studio.McpToolConfig)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.ToolConfigOrBooleanUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .mcpToolConfig(try Algolia.Agent.Studio.McpToolConfig.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mcpToolConfig(let value): try Algolia.Agent.Studio.McpToolConfig.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
