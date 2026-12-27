import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopSearchesResponseWithAnalytics: Hashable, Sendable, JSON.Coded {
        public var searches: [Algolia.Analytics.TopSearchesResponseWithAnalytics.Searches]

        public init(searches: [Algolia.Analytics.TopSearchesResponseWithAnalytics.Searches]) {
            self.searches = searches
        }
    }
}

extension Algolia.Analytics.TopSearchesResponseWithAnalytics.Searches {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickPositions: Hashable, Sendable, JSON.Coded {
        public var position: [Int64]?
        @Named("clickCount")
        public var clickCount: Int64?

        public init(position: [Int64]? = nil, clickCount: Int64? = nil) {
            self.position = position
            self.clickCount = clickCount
        }
    }
}

extension Algolia.Analytics.TopSearchesResponseWithAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Searches: Hashable, Sendable, JSON.Coded {
        public var search: String
        public var count: Int64
        @Named("clickPositions")
        public var clickPositions: [Algolia.Analytics.TopSearchesResponseWithAnalytics.Searches.ClickPositions]
        @Named("trackedSearchCount")
        public var trackedSearchCount: Int64
        @Named("clickCount")
        public var clickCount: Int64
        @Named("conversionCount")
        public var conversionCount: Int64
        @Named("nbHits")
        public var nbHits: Int64
        @Named("clickThroughRate")
        public var clickThroughRate: Double?
        @Named("averageClickPosition")
        public var averageClickPosition: Double?
        @Named("conversionRate")
        public var conversionRate: Double?

        public init(
            search: String,
            count: Int64,
            clickPositions: [Algolia.Analytics.TopSearchesResponseWithAnalytics.Searches.ClickPositions],
            trackedSearchCount: Int64,
            clickCount: Int64,
            conversionCount: Int64,
            nbHits: Int64,
            clickThroughRate: Double? = nil,
            averageClickPosition: Double? = nil,
            conversionRate: Double? = nil
        ) {
            self.search = search
            self.count = count
            self.clickPositions = clickPositions
            self.trackedSearchCount = trackedSearchCount
            self.clickCount = clickCount
            self.conversionCount = conversionCount
            self.nbHits = nbHits
            self.clickThroughRate = clickThroughRate
            self.averageClickPosition = averageClickPosition
            self.conversionRate = conversionRate
        }
    }
}
