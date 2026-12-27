import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessTokenRequest: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("grantType")
        public let grantType: Algolia.Crawler.AccessTokenRequest.GrantType
        @Named("clientId")
        public var clientId: String
        @Named("clientSecret")
        public var clientSecret: String
        public var scope: String?
        @Named("extraParameters")
        public var extraParameters: Algolia.Crawler.ExtraParameters?

        public init(url: String, clientId: String, clientSecret: String, scope: String? = nil, extraParameters: Algolia.Crawler.ExtraParameters? = nil) {
            self.url = url
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scope = scope
            self.extraParameters = extraParameters
            self.grantType = .clientCredentials
        }

        private init(url: String, grantType: Algolia.Crawler.AccessTokenRequest.GrantType, clientId: String, clientSecret: String, scope: String?, extraParameters: Algolia.Crawler.ExtraParameters?) {
            self.url = url
            self.grantType = grantType
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scope = scope
            self.extraParameters = extraParameters
        }
    }
}

extension Algolia.Crawler.AccessTokenRequest.GrantType {
    public var description: String { rawValue }
}

extension Algolia.Crawler.AccessTokenRequest {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientCredentials = "client_credentials"
    }
}
