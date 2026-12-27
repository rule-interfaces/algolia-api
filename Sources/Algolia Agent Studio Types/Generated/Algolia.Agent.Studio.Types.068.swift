import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedProviderResponseInput: Hashable, Sendable, JSON.Coded {
        @Named("defaultModel")
        public var defaultModel: String

        public init(defaultModel: String) {
            self.defaultModel = defaultModel
        }
    }
}
