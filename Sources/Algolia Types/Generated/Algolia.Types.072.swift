import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendCondition: Hashable, Sendable, JSON.Coded {
        public var filters: String?
        public var context: String?
        @Named("requestScope")
        public var requestScope: Algolia.RequestScope?

        public init(filters: String? = nil, context: String? = nil, requestScope: Algolia.RequestScope? = nil) {
            self.filters = filters
            self.context = context
            self.requestScope = requestScope
        }
    }
}
