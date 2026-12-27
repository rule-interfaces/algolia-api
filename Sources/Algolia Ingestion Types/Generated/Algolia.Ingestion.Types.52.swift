import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceCommercetools: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("projectKey")
        public var projectKey: String
        @Named("storeKeys")
        public var storeKeys: [String]?
        public var locales: [String]?
        @Named("fallbackIsInStockValue")
        public var fallbackIsInStockValue: Bool?
        @Named("productQueryPredicate")
        public var productQueryPredicate: String?
        @Named("useImagesObjects")
        public var useImagesObjects: Bool?
        @Named("customFields")
        public var customFields: Algolia.Ingestion.CommercetoolsCustomFields?

        public init(
            url: String,
            projectKey: String,
            storeKeys: [String]? = nil,
            locales: [String]? = nil,
            fallbackIsInStockValue: Bool? = nil,
            productQueryPredicate: String? = nil,
            useImagesObjects: Bool? = nil,
            customFields: Algolia.Ingestion.CommercetoolsCustomFields? = nil
        ) {
            self.url = url
            self.projectKey = projectKey
            self.storeKeys = storeKeys
            self.locales = locales
            self.fallbackIsInStockValue = fallbackIsInStockValue
            self.productQueryPredicate = productQueryPredicate
            self.useImagesObjects = useImagesObjects
            self.customFields = customFields
        }
    }
}
