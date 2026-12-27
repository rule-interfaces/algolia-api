import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        @Named("Accept-Language")
        public var acceptLanguage: String?
        @Named("Authorization")
        public var authorization: String?
        @Named("Cookie")
        public var cookie: String?

        public init(acceptLanguage: String? = nil, authorization: String? = nil, cookie: String? = nil) {
            self.acceptLanguage = acceptLanguage
            self.authorization = authorization
            self.cookie = cookie
        }
    }
}
