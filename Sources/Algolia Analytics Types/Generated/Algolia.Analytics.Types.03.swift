public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTopFiltersNoResultsResponse: Hashable, Sendable, JSON.Coded {
        public var values: [Algolia.Analytics.GetTopFiltersNoResultsValues]?

        public init(values: [Algolia.Analytics.GetTopFiltersNoResultsValues]? = nil) {
            self.values = values
        }
    }
}
