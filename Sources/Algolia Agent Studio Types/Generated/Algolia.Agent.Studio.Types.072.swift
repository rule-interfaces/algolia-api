public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantMessageV5: Hashable, Sendable, JSON.Coded {
        public let role: Algolia.Agent.Studio.AssistantMessageV5.Role
        public var id: String?
        public var parts: [Algolia.Agent.Studio.AssistantPartV5]?

        public init(id: String? = nil, parts: [Algolia.Agent.Studio.AssistantPartV5]? = nil) {
            self.id = id
            self.parts = parts
            self.role = .assistant
        }

        private init(role: Algolia.Agent.Studio.AssistantMessageV5.Role, id: String?, parts: [Algolia.Agent.Studio.AssistantPartV5]?) {
            self.role = role
            self.id = id
            self.parts = parts
        }
    }
}

extension Algolia.Agent.Studio.AssistantMessageV5.Role {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.AssistantMessageV5 {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}
