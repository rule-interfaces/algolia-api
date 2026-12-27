import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretKeyResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var value: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("agentIds")
        public var agentIds: [String]
        @Named("lastUsedAt")
        public var lastUsedAt: String?
        @Named("isDefault")
        public var isDefault: Bool?

        public init(id: String, name: String, value: String, createdAt: String, updatedAt: String, agentIds: [String], lastUsedAt: String? = nil, isDefault: Bool? = nil) {
            self.id = id
            self.name = name
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.agentIds = agentIds
            self.lastUsedAt = lastUsedAt
            self.isDefault = isDefault
        }
    }
}
