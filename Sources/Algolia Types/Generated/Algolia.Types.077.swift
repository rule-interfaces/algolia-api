import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseExtensions: Hashable, Sendable, JSON.Coded {
        @Named("queryCategorization")
        public var queryCategorization: Algolia.QueryCategorization?

        public init(queryCategorization: Algolia.QueryCategorization? = nil) {
            self.queryCategorization = queryCategorization
        }
    }
}
