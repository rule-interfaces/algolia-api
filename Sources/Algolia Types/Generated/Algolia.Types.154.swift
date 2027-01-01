import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PassthroughExternalProvider: Hashable, Sendable, JSON.Coded {
        @Named("configurationID")
        public var configurationId: String
        @Named("configurationParams")
        public var configurationParams: JSON?
        public var params: Algolia.MainInjectionQueryParameters?

        @inline(never)
        public init(configurationId: String, configurationParams: JSON? = nil, params: Algolia.MainInjectionQueryParameters? = nil) {
            self.configurationId = configurationId
            self.configurationParams = configurationParams
            self.params = params
        }
    }
}
