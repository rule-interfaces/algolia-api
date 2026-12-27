public import JSON

extension Algolia.Agent.Studio {
    public enum MessagePartAssistantMessageAGUI: Hashable, Sendable, JSON.Coded {
        indirect case textPartAgui(Algolia.Agent.Studio.TextPartAGUI)
        indirect case reasoningPartAgui(Algolia.Agent.Studio.ReasoningPartAGUI)
        indirect case toolCallPartAgui(Algolia.Agent.Studio.ToolCallPartAGUI)
        indirect case toolCallResultPartAgui(Algolia.Agent.Studio.ToolCallResultPartAGUI)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.MessagePartAssistantMessageAGUI {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tool-call") { return .toolCallPartAgui(try Algolia.Agent.Studio.ToolCallPartAGUI.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool-result") { return .toolCallResultPartAgui(try Algolia.Agent.Studio.ToolCallResultPartAGUI.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textPartAgui(try Algolia.Agent.Studio.TextPartAGUI.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("thinking") { return .reasoningPartAgui(try Algolia.Agent.Studio.ReasoningPartAGUI.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textPartAgui(let value): try Algolia.Agent.Studio.TextPartAGUI.coder.json(value)
                case .reasoningPartAgui(let value): try Algolia.Agent.Studio.ReasoningPartAGUI.coder.json(value)
                case .toolCallPartAgui(let value): try Algolia.Agent.Studio.ToolCallPartAGUI.coder.json(value)
                case .toolCallResultPartAgui(let value): try Algolia.Agent.Studio.ToolCallResultPartAGUI.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
