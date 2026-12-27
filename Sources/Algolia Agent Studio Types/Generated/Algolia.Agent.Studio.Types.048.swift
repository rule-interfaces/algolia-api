public import JSON

extension Algolia.Agent.Studio {
    public enum MessageV4: Hashable, Sendable, JSON.Coded {
        indirect case userMessageV4(Algolia.Agent.Studio.UserMessageV4)
        indirect case assistantMessageV4(Algolia.Agent.Studio.AssistantMessageV4)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.MessageV4 {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("user") { return .userMessageV4(try Algolia.Agent.Studio.UserMessageV4.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("assistant") { return .assistantMessageV4(try Algolia.Agent.Studio.AssistantMessageV4.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userMessageV4(let value): try Algolia.Agent.Studio.UserMessageV4.coder.json(value)
                case .assistantMessageV4(let value): try Algolia.Agent.Studio.AssistantMessageV4.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
