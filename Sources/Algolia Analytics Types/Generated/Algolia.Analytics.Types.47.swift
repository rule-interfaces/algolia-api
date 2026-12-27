import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsFilterParameters: Hashable, Sendable, JSON.Coded {
        @Named("filterAttribute")
        public var filterAttribute: String?
        @Named("filterValue")
        public var filterValue: String?

        public init(filterAttribute: String? = nil, filterValue: String? = nil) {
            self.filterAttribute = filterAttribute
            self.filterValue = filterValue
        }
    }
}
