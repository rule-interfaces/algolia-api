import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceShopify: Hashable, Sendable, JSON.Coded {
        @Named("shopURL")
        public var shopUrl: String
        @Named("featureFlags")
        public var featureFlags: JSON?

        public init(shopUrl: String, featureFlags: JSON? = nil) {
            self.shopUrl = shopUrl
            self.featureFlags = featureFlags
        }
    }
}
