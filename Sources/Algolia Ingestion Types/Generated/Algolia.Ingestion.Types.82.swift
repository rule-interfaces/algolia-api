public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShopifyMetafield: Hashable, Sendable, JSON.Coded {
        public var namespace: String
        public var key: String
        public var value: String

        public init(namespace: String, key: String, value: String) {
            self.namespace = namespace
            self.key = key
            self.value = value
        }
    }
}
