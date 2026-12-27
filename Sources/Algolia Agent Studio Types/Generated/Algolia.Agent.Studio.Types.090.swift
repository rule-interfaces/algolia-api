public import JSON

extension Algolia.Agent.Studio {
    public enum AssistantPartV4: Hashable, Sendable, JSON.Coded {
        indirect case stepStartPartV4(Algolia.Agent.Studio.StepStartPartV4)
        indirect case reasoningPartV4(Algolia.Agent.Studio.ReasoningPartV4)
        indirect case textPartV4(Algolia.Agent.Studio.TextPartV4)
        indirect case toolInvocationPartV4(Algolia.Agent.Studio.ToolInvocationPartV4)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.AssistantPartV4 {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("reasoning") { return .reasoningPartV4(try Algolia.Agent.Studio.ReasoningPartV4.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textPartV4(try Algolia.Agent.Studio.TextPartV4.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool-invocation") { return .toolInvocationPartV4(try Algolia.Agent.Studio.ToolInvocationPartV4.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("step-start") { return .stepStartPartV4(try Algolia.Agent.Studio.StepStartPartV4.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .stepStartPartV4(let value): try Algolia.Agent.Studio.StepStartPartV4.coder.json(value)
                case .reasoningPartV4(let value): try Algolia.Agent.Studio.ReasoningPartV4.coder.json(value)
                case .textPartV4(let value): try Algolia.Agent.Studio.TextPartV4.coder.json(value)
                case .toolInvocationPartV4(let value): try Algolia.Agent.Studio.ToolInvocationPartV4.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
