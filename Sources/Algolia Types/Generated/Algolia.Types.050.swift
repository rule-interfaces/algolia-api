import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalProvider: Hashable, Sendable, JSON.Coded {
        @Named("configurationParams")
        public var configurationParams: JSON?

        public init(configurationParams: JSON? = nil) {
            self.configurationParams = configurationParams
        }
    }
}
