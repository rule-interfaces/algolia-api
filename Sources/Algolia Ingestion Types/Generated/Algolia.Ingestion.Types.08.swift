import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("authenticationID")
        public var authenticationId: String
        public var name: String
        @Named("updatedAt")
        public var updatedAt: String

        public init(authenticationId: String, name: String, updatedAt: String) {
            self.authenticationId = authenticationId
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}
