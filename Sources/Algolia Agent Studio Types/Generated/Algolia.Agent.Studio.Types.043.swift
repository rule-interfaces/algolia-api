import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicProviderInput: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String
        @Named("baseUrl")
        public var baseUrl: String?
        @Named("workspaceId")
        public var workspaceId: String?

        public init(apiKey: String, baseUrl: String? = nil, workspaceId: String? = nil) {
            self.apiKey = apiKey
            self.baseUrl = baseUrl
            self.workspaceId = workspaceId
        }
    }
}
