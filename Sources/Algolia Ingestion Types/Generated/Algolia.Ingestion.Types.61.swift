import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceUpdateCommercetools: Hashable, Sendable, JSON.Coded {
        @Named("storeKeys")
        public var storeKeys: [String]?
        public var locales: [String]?
        public var url: String?
        @Named("fallbackIsInStockValue")
        public var fallbackIsInStockValue: Bool?
        @Named("productQueryPredicate")
        public var productQueryPredicate: String?
        @Named("useImagesObjects")
        public var useImagesObjects: Bool?
        @Named("categoriesCustomFieldsFullPath")
        public var categoriesCustomFieldsFullPath: Bool?
        @Named("customFields")
        public var customFields: Algolia.Ingestion.CommercetoolsCustomFields?

        public init(
            storeKeys: [String]? = nil,
            locales: [String]? = nil,
            url: String? = nil,
            fallbackIsInStockValue: Bool? = nil,
            productQueryPredicate: String? = nil,
            useImagesObjects: Bool? = nil,
            categoriesCustomFieldsFullPath: Bool? = nil,
            customFields: Algolia.Ingestion.CommercetoolsCustomFields? = nil
        ) {
            self.storeKeys = storeKeys
            self.locales = locales
            self.url = url
            self.fallbackIsInStockValue = fallbackIsInStockValue
            self.productQueryPredicate = productQueryPredicate
            self.useImagesObjects = useImagesObjects
            self.categoriesCustomFieldsFullPath = categoriesCustomFieldsFullPath
            self.customFields = customFields
        }
    }
}
