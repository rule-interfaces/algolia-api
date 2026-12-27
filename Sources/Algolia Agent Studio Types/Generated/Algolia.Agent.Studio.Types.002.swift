import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedDomainResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("appId")
        public var appId: String
        @Named("agentId")
        public var agentId: String
        public var domain: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(id: String, appId: String, agentId: String, domain: String, createdAt: String, updatedAt: String) {
            self.id = id
            self.appId = appId
            self.agentId = agentId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
