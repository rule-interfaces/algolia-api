import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendedForYouQueryParameters: Hashable, Sendable, JSON.Coded {
        @Named("userToken")
        public var userToken: String
        public var filters: String?
        @Named("facetFilters")
        public var facetFilters: Algolia.FacetFilters?
        @Named("numericFilters")
        public var numericFilters: Algolia.NumericFilters?
        @Named("tagFilters")
        public var tagFilters: Algolia.TagFilters?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?
        public var analytics: Bool?
        @Named("clickAnalytics")
        public var clickAnalytics: Bool?
        @Named("analyticsTags")
        public var analyticsTags: [String]?
        @Named("enableRules")
        public var enableRules: Bool?
        @Named("ruleContexts")
        public var ruleContexts: [String]?
        @Named("getRankingInfo")
        public var getRankingInfo: Bool?

        public init(
            userToken: String,
            filters: String? = nil,
            facetFilters: Algolia.FacetFilters? = nil,
            numericFilters: Algolia.NumericFilters? = nil,
            tagFilters: Algolia.TagFilters? = nil,
            attributesToRetrieve: [String]? = nil,
            analytics: Bool? = nil,
            clickAnalytics: Bool? = nil,
            analyticsTags: [String]? = nil,
            enableRules: Bool? = nil,
            ruleContexts: [String]? = nil,
            getRankingInfo: Bool? = nil
        ) {
            self.userToken = userToken
            self.filters = filters
            self.facetFilters = facetFilters
            self.numericFilters = numericFilters
            self.tagFilters = tagFilters
            self.attributesToRetrieve = attributesToRetrieve
            self.analytics = analytics
            self.clickAnalytics = clickAnalytics
            self.analyticsTags = analyticsTags
            self.enableRules = enableRules
            self.ruleContexts = ruleContexts
            self.getRankingInfo = getRankingInfo
        }
    }
}
