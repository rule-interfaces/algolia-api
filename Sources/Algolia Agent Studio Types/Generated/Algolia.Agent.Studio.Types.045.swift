import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MistralProviderInput: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String
        @Named("baseUrl")
        public var baseUrl: String?

        public init(apiKey: String, baseUrl: String? = nil) {
            self.apiKey = apiKey
            self.baseUrl = baseUrl
        }
    }
}
