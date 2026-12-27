public import JSON

extension Algolia.Agent.Studio {
    public enum AssistantPartV5: Hashable, Sendable, JSON.Coded {
        indirect case stepStartPartV5(Algolia.Agent.Studio.StepStartPartV5)
        indirect case textPartV5(Algolia.Agent.Studio.TextPartV5)
        indirect case reasoningPartV5(Algolia.Agent.Studio.ReasoningPartV5)
        indirect case dataGuardrailViolationPartV5(Algolia.Agent.Studio.DataGuardrailViolationPartV5)
        indirect case dataPartV5(Algolia.Agent.Studio.DataPartV5)
        indirect case toolPartV5(Algolia.Agent.Studio.ToolPartV5)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.AssistantPartV5 {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textPartV5(try Algolia.Agent.Studio.TextPartV5.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning") { return .reasoningPartV5(try Algolia.Agent.Studio.ReasoningPartV5.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("data-guardrail-violation") {
                    return .dataGuardrailViolationPartV5(try Algolia.Agent.Studio.DataGuardrailViolationPartV5.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("step-start") { return .stepStartPartV5(try Algolia.Agent.Studio.StepStartPartV5.coder.parse(json: json)) }
                if json.isObject && Algolia.Agent.Studio.has(json, ["type", "toolCallId"]) { return .toolPartV5(try Algolia.Agent.Studio.ToolPartV5.coder.parse(json: json)) }
                if json.isObject && Algolia.Agent.Studio.has(json, ["type"]) { return .dataPartV5(try Algolia.Agent.Studio.DataPartV5.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .stepStartPartV5(let value): try Algolia.Agent.Studio.StepStartPartV5.coder.json(value)
                case .textPartV5(let value): try Algolia.Agent.Studio.TextPartV5.coder.json(value)
                case .reasoningPartV5(let value): try Algolia.Agent.Studio.ReasoningPartV5.coder.json(value)
                case .dataGuardrailViolationPartV5(let value): try Algolia.Agent.Studio.DataGuardrailViolationPartV5.coder.json(value)
                case .dataPartV5(let value): try Algolia.Agent.Studio.DataPartV5.coder.json(value)
                case .toolPartV5(let value): try Algolia.Agent.Studio.ToolPartV5.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
