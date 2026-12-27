public import JSON

extension Algolia.Agent.Studio {
    public enum AgentCompletionRequestUnion: Hashable, Sendable, JSON.Coded {
        indirect case agentCompletionRequest(Algolia.Agent.Studio.AgentCompletionRequest)
        indirect case aguiCompletionRequest(Algolia.Agent.Studio.AguiCompletionRequest)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.AgentCompletionRequestUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Agent.Studio.has(json, ["threadId", "runId", "messages"]) {
                    return .aguiCompletionRequest(try Algolia.Agent.Studio.AguiCompletionRequest.coder.parse(json: json))
                }
                if json.isObject { return .agentCompletionRequest(try Algolia.Agent.Studio.AgentCompletionRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .agentCompletionRequest(let value): try Algolia.Agent.Studio.AgentCompletionRequest.coder.json(value)
                case .aguiCompletionRequest(let value): try Algolia.Agent.Studio.AguiCompletionRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
