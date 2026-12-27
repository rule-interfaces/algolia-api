public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTopFiltersNoResultsValues: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var values: [Algolia.Analytics.GetTopFiltersNoResultsValue]

        public init(count: Int64, values: [Algolia.Analytics.GetTopFiltersNoResultsValue]) {
            self.count = count
            self.values = values
        }
    }
}
