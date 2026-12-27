public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricDate: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var metrics: [Algolia.Analytics.MetricResult]?

        public init(date: String? = nil, metrics: [Algolia.Analytics.MetricResult]? = nil) {
            self.date = date
            self.metrics = metrics
        }
    }
}
