import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleServiceAccountKey: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Agent.Studio.GoogleServiceAccountKey.TypeValue
        @Named("projectId")
        public var projectId: String
        @Named("privateKey")
        public var privateKey: String
        @Named("clientEmail")
        public var clientEmail: String
        @Named("tokenUri")
        public var tokenUri: String
        @Rest
        public var additional: [String: JSON]

        public init(projectId: String, privateKey: String, clientEmail: String, tokenUri: String, additional: [String: JSON] = [:]) {
            self.projectId = projectId
            self.privateKey = privateKey
            self.clientEmail = clientEmail
            self.tokenUri = tokenUri
            self.additional = additional
            self.type = .serviceAccount
        }

        private init(type: Algolia.Agent.Studio.GoogleServiceAccountKey.TypeValue, projectId: String, privateKey: String, clientEmail: String, tokenUri: String, additional: [String: JSON]) {
            self.type = type
            self.projectId = projectId
            self.privateKey = privateKey
            self.clientEmail = clientEmail
            self.tokenUri = tokenUri
            self.additional = additional
        }
    }
}

extension Algolia.Agent.Studio.GoogleServiceAccountKey.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.GoogleServiceAccountKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccount = "service_account"
    }
}
