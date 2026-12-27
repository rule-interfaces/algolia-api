import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceBigCommerce: Hashable, Sendable, JSON.Coded {
        @Named("storeHash")
        public var storeHash: String
        public var channel: Algolia.Ingestion.BigCommerceChannel?
        @Named("customFields")
        public var customFields: [String]?
        @Named("productMetafields")
        public var productMetafields: [Algolia.Ingestion.BigCommerceMetafield]?
        @Named("variantMetafields")
        public var variantMetafields: [Algolia.Ingestion.BigCommerceMetafield]?

        public init(
            storeHash: String,
            channel: Algolia.Ingestion.BigCommerceChannel? = nil,
            customFields: [String]? = nil,
            productMetafields: [Algolia.Ingestion.BigCommerceMetafield]? = nil,
            variantMetafields: [Algolia.Ingestion.BigCommerceMetafield]? = nil
        ) {
            self.storeHash = storeHash
            self.channel = channel
            self.customFields = customFields
            self.productMetafields = productMetafields
            self.variantMetafields = variantMetafields
        }
    }
}
