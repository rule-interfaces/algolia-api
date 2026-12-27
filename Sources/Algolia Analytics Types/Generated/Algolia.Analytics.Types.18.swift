public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var series: [Algolia.Analytics.TimeseriesResponse.Series]?

        public init(series: [Algolia.Analytics.TimeseriesResponse.Series]? = nil) {
            self.series = series
        }
    }
}

extension Algolia.Analytics.TimeseriesResponse.Series {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dates: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var metrics: JSON

        public init(date: String, metrics: JSON) {
            self.date = date
            self.metrics = metrics
        }
    }
}

extension Algolia.Analytics.TimeseriesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Series: Hashable, Sendable, JSON.Coded {
        public var totals: JSON
        public var dates: [Algolia.Analytics.TimeseriesResponse.Series.Dates]
        public var key: JSON?

        public init(totals: JSON, dates: [Algolia.Analytics.TimeseriesResponse.Series.Dates], key: JSON? = nil) {
            self.totals = totals
            self.dates = dates
            self.key = key
        }
    }
}
