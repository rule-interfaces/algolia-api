public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesVariant: Hashable, Sendable, JSON.Coded {
        public var dates: [Algolia.Analytics.MetricDate]?

        public init(dates: [Algolia.Analytics.MetricDate]? = nil) {
            self.dates = dates
        }
    }
}
