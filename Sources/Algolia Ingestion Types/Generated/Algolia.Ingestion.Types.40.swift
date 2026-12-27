import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthGoogleServiceAccount: Hashable, Sendable, JSON.Coded {
        @Named("clientEmail")
        public var clientEmail: String
        @Named("privateKey")
        public var privateKey: String

        public init(clientEmail: String, privateKey: String) {
            self.clientEmail = clientEmail
            self.privateKey = privateKey
        }
    }
}
