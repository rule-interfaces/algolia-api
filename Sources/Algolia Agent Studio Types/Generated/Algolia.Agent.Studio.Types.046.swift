import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VertexAIProviderInput: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String?
        public var project: String?
        public var location: String?
        @Named("serviceAccountKey")
        public var serviceAccountKey: Algolia.Agent.Studio.GoogleServiceAccountKey?

        public init(apiKey: String? = nil, project: String? = nil, location: String? = nil, serviceAccountKey: Algolia.Agent.Studio.GoogleServiceAccountKey? = nil) {
            self.apiKey = apiKey
            self.project = project
            self.location = location
            self.serviceAccountKey = serviceAccountKey
        }
    }
}
