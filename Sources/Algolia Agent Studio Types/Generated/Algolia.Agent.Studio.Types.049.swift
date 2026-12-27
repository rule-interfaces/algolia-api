public import JSON

extension Algolia.Agent.Studio {
    public enum MessageV5: Hashable, Sendable, JSON.Coded {
        indirect case userMessageV5(Algolia.Agent.Studio.UserMessageV5)
        indirect case assistantMessageV5(Algolia.Agent.Studio.AssistantMessageV5)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.MessageV5 {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("user") { return .userMessageV5(try Algolia.Agent.Studio.UserMessageV5.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("assistant") { return .assistantMessageV5(try Algolia.Agent.Studio.AssistantMessageV5.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userMessageV5(let value): try Algolia.Agent.Studio.UserMessageV5.coder.json(value)
                case .assistantMessageV5(let value): try Algolia.Agent.Studio.AssistantMessageV5.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
