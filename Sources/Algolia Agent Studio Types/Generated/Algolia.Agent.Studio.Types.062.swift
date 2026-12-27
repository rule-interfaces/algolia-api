public import JSON

extension Algolia.Agent.Studio {
    public enum ItemsUnionAguiCompletionRequest: Hashable, Sendable, JSON.Coded {
        indirect case userMessageAgui(Algolia.Agent.Studio.UserMessageAGUI)
        indirect case assistantMessageAgui(Algolia.Agent.Studio.AssistantMessageAGUI)
        indirect case toolMessageAgui(Algolia.Agent.Studio.ToolMessageAGUI)
        indirect case reasoningMessageAgui(Algolia.Agent.Studio.ReasoningMessageAGUI)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.ItemsUnionAguiCompletionRequest {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("tool") { return .toolMessageAgui(try Algolia.Agent.Studio.ToolMessageAGUI.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("user") { return .userMessageAgui(try Algolia.Agent.Studio.UserMessageAGUI.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("reasoning") { return .reasoningMessageAgui(try Algolia.Agent.Studio.ReasoningMessageAGUI.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("assistant") { return .assistantMessageAgui(try Algolia.Agent.Studio.AssistantMessageAGUI.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userMessageAgui(let value): try Algolia.Agent.Studio.UserMessageAGUI.coder.json(value)
                case .assistantMessageAgui(let value): try Algolia.Agent.Studio.AssistantMessageAGUI.coder.json(value)
                case .toolMessageAgui(let value): try Algolia.Agent.Studio.ToolMessageAGUI.coder.json(value)
                case .reasoningMessageAgui(let value): try Algolia.Agent.Studio.ReasoningMessageAGUI.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
