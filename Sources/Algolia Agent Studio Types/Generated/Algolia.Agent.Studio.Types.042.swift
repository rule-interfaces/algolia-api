import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaseProviderInput: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String

        public init(apiKey: String) {
            self.apiKey = apiKey
        }
    }
}
