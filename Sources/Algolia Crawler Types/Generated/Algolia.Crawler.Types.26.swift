import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthRequest: Hashable, Sendable, JSON.Coded {
        @Named("accessTokenRequest")
        public var accessTokenRequest: Algolia.Crawler.AccessTokenRequest

        public init(accessTokenRequest: Algolia.Crawler.AccessTokenRequest) {
            self.accessTokenRequest = accessTokenRequest
        }
    }
}
