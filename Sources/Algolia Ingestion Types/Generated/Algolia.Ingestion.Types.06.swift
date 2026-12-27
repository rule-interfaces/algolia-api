import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationCreateResponse: Hashable, Sendable, JSON.Coded {
        @Named("authenticationID")
        public var authenticationId: String
        public var name: String
        @Named("createdAt")
        public var createdAt: String

        public init(authenticationId: String, name: String, createdAt: String) {
            self.authenticationId = authenticationId
            self.name = name
            self.createdAt = createdAt
        }
    }
}
