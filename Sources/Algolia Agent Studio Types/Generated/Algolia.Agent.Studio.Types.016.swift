import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderAuthenticationResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("providerName")
        public var providerName: String
        public var input: Algolia.Agent.Studio.InputUnionProviderAuthenticationResponse
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("lastUsedAt")
        public var lastUsedAt: String?

        public init(
            id: String,
            name: String,
            providerName: String,
            input: Algolia.Agent.Studio.InputUnionProviderAuthenticationResponse,
            createdAt: String,
            updatedAt: String,
            lastUsedAt: String? = nil
        ) {
            self.id = id
            self.name = name
            self.providerName = providerName
            self.input = input
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
        }
    }
}
