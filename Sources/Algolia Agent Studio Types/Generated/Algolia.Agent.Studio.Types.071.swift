public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMessageV5: Hashable, Sendable, JSON.Coded {
        public let role: Algolia.Agent.Studio.UserMessageV5.Role
        public var id: String?
        public var parts: [Algolia.Agent.Studio.TextPartV5]?
        public var metadata: Algolia.Agent.Studio.UserMessageMetadataV5?

        public init(id: String? = nil, parts: [Algolia.Agent.Studio.TextPartV5]? = nil, metadata: Algolia.Agent.Studio.UserMessageMetadataV5? = nil) {
            self.id = id
            self.parts = parts
            self.metadata = metadata
            self.role = .user
        }

        private init(role: Algolia.Agent.Studio.UserMessageV5.Role, id: String?, parts: [Algolia.Agent.Studio.TextPartV5]?, metadata: Algolia.Agent.Studio.UserMessageMetadataV5?) {
            self.role = role
            self.id = id
            self.parts = parts
            self.metadata = metadata
        }
    }
}

extension Algolia.Agent.Studio.UserMessageV5.Role {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.UserMessageV5 {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
