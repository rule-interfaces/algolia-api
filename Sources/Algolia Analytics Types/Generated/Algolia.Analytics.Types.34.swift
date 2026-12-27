import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopHitsResponseWithAnalytics: Hashable, Sendable, JSON.Coded {
        public var hits: [Algolia.Analytics.TopHitsResponseWithAnalytics.Hits]

        public init(hits: [Algolia.Analytics.TopHitsResponseWithAnalytics.Hits]) {
            self.hits = hits
        }
    }
}

extension Algolia.Analytics.TopHitsResponseWithAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hits: Hashable, Sendable, JSON.Coded {
        public var hit: String
        public var count: Int64
        @Named("trackedHitCount")
        public var trackedHitCount: Int64
        @Named("clickCount")
        public var clickCount: Int64
        @Named("conversionCount")
        public var conversionCount: Int64
        @Named("clickThroughRate")
        public var clickThroughRate: Double?
        @Named("conversionRate")
        public var conversionRate: Double?

        public init(hit: String, count: Int64, trackedHitCount: Int64, clickCount: Int64, conversionCount: Int64, clickThroughRate: Double? = nil, conversionRate: Double? = nil) {
            self.hit = hit
            self.count = count
            self.trackedHitCount = trackedHitCount
            self.clickCount = clickCount
            self.conversionCount = conversionCount
            self.clickThroughRate = clickThroughRate
            self.conversionRate = conversionRate
        }
    }
}
