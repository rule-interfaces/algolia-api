import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchExtensions: Hashable, Sendable, JSON.Coded {
        @Named("queryCategorization")
        public var queryCategorization: Algolia.SearchExtensionsQueryCategorization?

        public init(queryCategorization: Algolia.SearchExtensionsQueryCategorization? = nil) {
            self.queryCategorization = queryCategorization
        }
    }
}
