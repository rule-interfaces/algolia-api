import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchExtensionsQueryCategorization: Hashable, Sendable, JSON.Coded {
        @Named("enableCategoriesRetrieval")
        public var enableCategoriesRetrieval: Bool?
        @Named("enableAutoFiltering")
        public var enableAutoFiltering: Bool?

        public init(enableCategoriesRetrieval: Bool? = nil, enableAutoFiltering: Bool? = nil) {
            self.enableCategoriesRetrieval = enableCategoriesRetrieval
            self.enableAutoFiltering = enableAutoFiltering
        }
    }
}
