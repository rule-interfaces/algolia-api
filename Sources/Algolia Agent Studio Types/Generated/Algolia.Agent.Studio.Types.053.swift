public import JSON

extension Algolia.Agent.Studio {
    public enum MessagePart: Hashable, Sendable, JSON.Coded {
        indirect case textPart(Algolia.Agent.Studio.TextPart)
        indirect case toolCallPart(Algolia.Agent.Studio.ToolCallPart)
        indirect case toolResultPart(Algolia.Agent.Studio.ToolResultPart)
        indirect case startPart(Algolia.Agent.Studio.StartPart)
        indirect case startStepPart(Algolia.Agent.Studio.StartStepPart)
        indirect case reasoningPart(Algolia.Agent.Studio.ReasoningPart)
        indirect case toolApprovalRequestPart(Algolia.Agent.Studio.ToolApprovalRequestPart)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.MessagePart {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tool-call") { return .toolCallPart(try Algolia.Agent.Studio.ToolCallPart.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool-result") { return .toolResultPart(try Algolia.Agent.Studio.ToolResultPart.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool-approval-request") { return .toolApprovalRequestPart(try Algolia.Agent.Studio.ToolApprovalRequestPart.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textPart(try Algolia.Agent.Studio.TextPart.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning") { return .reasoningPart(try Algolia.Agent.Studio.ReasoningPart.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("start") { return .startPart(try Algolia.Agent.Studio.StartPart.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("start-step") { return .startStepPart(try Algolia.Agent.Studio.StartStepPart.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textPart(let value): try Algolia.Agent.Studio.TextPart.coder.json(value)
                case .toolCallPart(let value): try Algolia.Agent.Studio.ToolCallPart.coder.json(value)
                case .toolResultPart(let value): try Algolia.Agent.Studio.ToolResultPart.coder.json(value)
                case .startPart(let value): try Algolia.Agent.Studio.StartPart.coder.json(value)
                case .startStepPart(let value): try Algolia.Agent.Studio.StartStepPart.coder.json(value)
                case .reasoningPart(let value): try Algolia.Agent.Studio.ReasoningPart.coder.json(value)
                case .toolApprovalRequestPart(let value): try Algolia.Agent.Studio.ToolApprovalRequestPart.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
