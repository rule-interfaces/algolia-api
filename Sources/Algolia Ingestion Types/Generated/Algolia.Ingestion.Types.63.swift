import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceUpdateShopify: Hashable, Sendable, JSON.Coded {
        @Named("featureFlags")
        public var featureFlags: JSON?

        public init(featureFlags: JSON? = nil) {
            self.featureFlags = featureFlags
        }
    }
}
