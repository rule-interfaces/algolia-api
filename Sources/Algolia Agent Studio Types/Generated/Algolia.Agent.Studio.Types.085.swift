import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMessageAGUI: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let role: Algolia.Agent.Studio.UserMessageAGUI.Role
        public var content: String
        public var parts: [Algolia.Agent.Studio.TextPartAGUI]?
        @Named("createdAt")
        public var createdAt: String?
        public var metadata: Algolia.Agent.Studio.UserMessageMetadataAGUI?

        public init(id: String, content: String, parts: [Algolia.Agent.Studio.TextPartAGUI]? = nil, createdAt: String? = nil, metadata: Algolia.Agent.Studio.UserMessageMetadataAGUI? = nil) {
            self.id = id
            self.content = content
            self.parts = parts
            self.createdAt = createdAt
            self.metadata = metadata
            self.role = .user
        }

        private init(
            id: String,
            role: Algolia.Agent.Studio.UserMessageAGUI.Role,
            content: String,
            parts: [Algolia.Agent.Studio.TextPartAGUI]?,
            createdAt: String?,
            metadata: Algolia.Agent.Studio.UserMessageMetadataAGUI?
        ) {
            self.id = id
            self.role = role
            self.content = content
            self.parts = parts
            self.createdAt = createdAt
            self.metadata = metadata
        }
    }
}

extension Algolia.Agent.Studio.UserMessageAGUI.Role {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.UserMessageAGUI {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
