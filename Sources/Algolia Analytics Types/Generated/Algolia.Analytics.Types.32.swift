import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopSearchesResponseWithRevenueAnalytics: Hashable, Sendable, JSON.Coded {
        public var searches: [Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches]

        public init(searches: [Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches]) {
            self.searches = searches
        }
    }
}

extension Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches {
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

extension Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currencies: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var revenue: Double?

        public init(currency: String? = nil, revenue: Double? = nil) {
            self.currency = currency
            self.revenue = revenue
        }
    }
}

extension Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Searches: Hashable, Sendable, JSON.Coded {
        public var search: String
        public var count: Int64
        @Named("clickPositions")
        public var clickPositions: [Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches.ClickPositions]
        @Named("trackedSearchCount")
        public var trackedSearchCount: Int64
        @Named("clickCount")
        public var clickCount: Int64
        @Named("conversionCount")
        public var conversionCount: Int64
        @Named("nbHits")
        public var nbHits: Int64
        public var currencies: [String: Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches.Currencies]
        @Named("addToCartCount")
        public var addToCartCount: Int64
        @Named("purchaseCount")
        public var purchaseCount: Int64
        @Named("clickThroughRate")
        public var clickThroughRate: Double?
        @Named("averageClickPosition")
        public var averageClickPosition: Double?
        @Named("conversionRate")
        public var conversionRate: Double?
        @Named("addToCartRate")
        public var addToCartRate: Double?
        @Named("purchaseRate")
        public var purchaseRate: Double?

        public init(
            search: String,
            count: Int64,
            clickPositions: [Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches.ClickPositions],
            trackedSearchCount: Int64,
            clickCount: Int64,
            conversionCount: Int64,
            nbHits: Int64,
            currencies: [String: Algolia.Analytics.TopSearchesResponseWithRevenueAnalytics.Searches.Currencies],
            addToCartCount: Int64,
            purchaseCount: Int64,
            clickThroughRate: Double? = nil,
            averageClickPosition: Double? = nil,
            conversionRate: Double? = nil,
            addToCartRate: Double? = nil,
            purchaseRate: Double? = nil
        ) {
            self.search = search
            self.count = count
            self.clickPositions = clickPositions
            self.trackedSearchCount = trackedSearchCount
            self.clickCount = clickCount
            self.conversionCount = conversionCount
            self.nbHits = nbHits
            self.currencies = currencies
            self.addToCartCount = addToCartCount
            self.purchaseCount = purchaseCount
            self.clickThroughRate = clickThroughRate
            self.averageClickPosition = averageClickPosition
            self.conversionRate = conversionRate
            self.addToCartRate = addToCartRate
            self.purchaseRate = purchaseRate
        }
    }
}
