import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICompatibleProviderInput: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String
        @Named("baseUrl")
        public var baseUrl: String
        @Named("defaultModel")
        public var defaultModel: String

        public init(apiKey: String, baseUrl: String, defaultModel: String) {
            self.apiKey = apiKey
            self.baseUrl = baseUrl
            self.defaultModel = defaultModel
        }
    }
}
