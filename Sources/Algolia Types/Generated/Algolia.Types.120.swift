import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultsItem: Hashable, Sendable, JSON.Coded {
        public var compositions: [String: Algolia.ResultsCompositionInfoResponse]
        @Named("abTestID")
        public var abTestId: Int64?
        @Named("abTestVariantID")
        public var abTestVariantId: Int64?
        @Named("aroundLatLng")
        public var aroundLatLng: String?
        @Named("automaticRadius")
        public var automaticRadius: String?
        public var exhaustive: Algolia.SearchResultsItem.Exhaustive?
        @Named("appliedRules")
        public var appliedRules: [JSON]?
        @Named("exhaustiveFacetsCount")
        public var exhaustiveFacetsCount: Bool?
        @Named("exhaustiveNbHits")
        public var exhaustiveNbHits: Bool?
        @Named("exhaustiveTypo")
        public var exhaustiveTypo: Bool?
        public var facets: [String: [String: Int64]]?
        public var facetsStats: [String: Algolia.SearchResultsItem.FacetsStats]?
        public var index: String?
        @Named("indexUsed")
        public var indexUsed: String?
        public var message: String?
        @Named("nbSortedHits")
        public var nbSortedHits: Int64?
        @Named("parsedQuery")
        public var parsedQuery: String?
        @Named("processingTimeMS")
        public var processingTimeMs: Int64?
        @Named("processingTimingsMS")
        public var processingTimingsMs: JSON?
        @Named("queryAfterRemoval")
        public var queryAfterRemoval: String?
        public var redirect: Algolia.SearchResultsItem.Redirect?
        @Named("renderingContent")
        public var renderingContent: Algolia.CompositionRenderingContent?
        @Named("serverTimeMS")
        public var serverTimeMs: Int64?
        @Named("serverUsed")
        public var serverUsed: String?
        @Named("userData")
        public var userData: JSON?
        @Named("queryID")
        public var queryId: String?
        @Named("_automaticInsights")
        public var automaticInsights: Bool?
        public var hits: [Algolia.CompositionHit]?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        @Named("nbHits")
        public var nbHits: Int64?
        @Named("nbPages")
        public var nbPages: Int64?
        public var page: Int64?
        public var params: String?
        public var query: String?
        @Named("feedID")
        public var feedId: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            compositions: [String: Algolia.ResultsCompositionInfoResponse],
            abTestId: Int64? = nil,
            abTestVariantId: Int64? = nil,
            aroundLatLng: String? = nil,
            automaticRadius: String? = nil,
            exhaustive: Algolia.SearchResultsItem.Exhaustive? = nil,
            appliedRules: [JSON]? = nil,
            exhaustiveFacetsCount: Bool? = nil,
            exhaustiveNbHits: Bool? = nil,
            exhaustiveTypo: Bool? = nil,
            facets: [String: [String: Int64]]? = nil,
            facetsStats: [String: Algolia.SearchResultsItem.FacetsStats]? = nil,
            index: String? = nil,
            indexUsed: String? = nil,
            message: String? = nil,
            nbSortedHits: Int64? = nil,
            parsedQuery: String? = nil,
            processingTimeMs: Int64? = nil,
            processingTimingsMs: JSON? = nil,
            queryAfterRemoval: String? = nil,
            redirect: Algolia.SearchResultsItem.Redirect? = nil,
            renderingContent: Algolia.CompositionRenderingContent? = nil,
            serverTimeMs: Int64? = nil,
            serverUsed: String? = nil,
            userData: JSON? = nil,
            queryId: String? = nil,
            automaticInsights: Bool? = nil,
            hits: [Algolia.CompositionHit]? = nil,
            hitsPerPage: Int64? = nil,
            nbHits: Int64? = nil,
            nbPages: Int64? = nil,
            page: Int64? = nil,
            params: String? = nil,
            query: String? = nil,
            feedId: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.compositions = compositions
            self.abTestId = abTestId
            self.abTestVariantId = abTestVariantId
            self.aroundLatLng = aroundLatLng
            self.automaticRadius = automaticRadius
            self.exhaustive = exhaustive
            self.appliedRules = appliedRules
            self.exhaustiveFacetsCount = exhaustiveFacetsCount
            self.exhaustiveNbHits = exhaustiveNbHits
            self.exhaustiveTypo = exhaustiveTypo
            self.facets = facets
            self.facetsStats = facetsStats
            self.index = index
            self.indexUsed = indexUsed
            self.message = message
            self.nbSortedHits = nbSortedHits
            self.parsedQuery = parsedQuery
            self.processingTimeMs = processingTimeMs
            self.processingTimingsMs = processingTimingsMs
            self.queryAfterRemoval = queryAfterRemoval
            self.redirect = redirect
            self.renderingContent = renderingContent
            self.serverTimeMs = serverTimeMs
            self.serverUsed = serverUsed
            self.userData = userData
            self.queryId = queryId
            self.automaticInsights = automaticInsights
            self.hits = hits
            self.hitsPerPage = hitsPerPage
            self.nbHits = nbHits
            self.nbPages = nbPages
            self.page = page
            self.params = params
            self.query = query
            self.feedId = feedId
            self.additional = additional
        }
    }
}

extension Algolia.SearchResultsItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exhaustive: Hashable, Sendable, JSON.Coded {
        @Named("facetsCount")
        public var facetsCount: Bool?
        @Named("facetValues")
        public var facetValues: Bool?
        @Named("nbHits")
        public var nbHits: Bool?
        @Named("rulesMatch")
        public var rulesMatch: Bool?
        public var typo: Bool?

        public init(facetsCount: Bool? = nil, facetValues: Bool? = nil, nbHits: Bool? = nil, rulesMatch: Bool? = nil, typo: Bool? = nil) {
            self.facetsCount = facetsCount
            self.facetValues = facetValues
            self.nbHits = nbHits
            self.rulesMatch = rulesMatch
            self.typo = typo
        }
    }
}

extension Algolia.SearchResultsItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetsStats: Hashable, Sendable, JSON.Coded {
        public var min: Double?
        public var max: Double?
        public var avg: Double?
        public var sum: Double?

        public init(min: Double? = nil, max: Double? = nil, avg: Double? = nil, sum: Double? = nil) {
            self.min = min
            self.max = max
            self.avg = avg
            self.sum = sum
        }
    }
}

extension Algolia.SearchResultsItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        public var index: [Algolia.RedirectRuleIndexMetadata]?

        public init(index: [Algolia.RedirectRuleIndexMetadata]? = nil) {
            self.index = index
        }
    }
}
