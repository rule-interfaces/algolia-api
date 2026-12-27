public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMessageV4: Hashable, Sendable, JSON.Coded {
        public let role: Algolia.Agent.Studio.UserMessageV4.Role
        public var content: String
        public var id: String?
        public var parts: [Algolia.Agent.Studio.TextPartV4]?
        public var annotations: [JSON]?

        public init(content: String, id: String? = nil, parts: [Algolia.Agent.Studio.TextPartV4]? = nil, annotations: [JSON]? = nil) {
            self.content = content
            self.id = id
            self.parts = parts
            self.annotations = annotations
            self.role = .user
        }

        private init(role: Algolia.Agent.Studio.UserMessageV4.Role, content: String, id: String?, parts: [Algolia.Agent.Studio.TextPartV4]?, annotations: [JSON]?) {
            self.role = role
            self.content = content
            self.id = id
            self.parts = parts
            self.annotations = annotations
        }
    }
}

extension Algolia.Agent.Studio.UserMessageV4.Role {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.UserMessageV4 {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
