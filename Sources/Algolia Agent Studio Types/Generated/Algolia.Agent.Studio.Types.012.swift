import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationConfigResponse: Hashable, Sendable, JSON.Coded {
        @Named("maxRetentionDays")
        public var maxRetentionDays: Int64

        public init(maxRetentionDays: Int64) {
            self.maxRetentionDays = maxRetentionDays
        }
    }
}
