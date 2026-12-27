public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShopifyInput: Hashable, Sendable, JSON.Coded {
        public var metafields: [Algolia.Ingestion.ShopifyMetafield]
        public var market: Algolia.Ingestion.ShopifyMarket

        public init(metafields: [Algolia.Ingestion.ShopifyMetafield], market: Algolia.Ingestion.ShopifyMarket) {
            self.metafields = metafields
            self.market = market
        }
    }
}
