public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthOAuth: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var clientId: String?
        public var clientSecret: String?
        public var code: String?
        public var scope: String?

        public init(url: String, clientId: String? = nil, clientSecret: String? = nil, code: String? = nil, scope: String? = nil) {
            self.url = url
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.scope = scope
        }
    }
}
