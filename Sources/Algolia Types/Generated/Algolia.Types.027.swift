import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseResponse: Hashable, Sendable, JSON.Coded {
        public var hits: [Algolia.Hit]
        @Named("abTestID")
        public var abTestId: Int64?
        @Named("abTestVariantID")
        public var abTestVariantId: Int64?
        @Named("aroundLatLng")
        public var aroundLatLng: String?
        @Named("automaticRadius")
        public var automaticRadius: String?
        public var exhaustive: Algolia.BrowseResponse.Exhaustive?
        @Named("appliedRules")
        public var appliedRules: [JSON]?
        @Named("exhaustiveFacetsCount")
        public var exhaustiveFacetsCount: Bool?
        @Named("exhaustiveNbHits")
        public var exhaustiveNbHits: Bool?
        @Named("exhaustiveTypo")
        public var exhaustiveTypo: Bool?
        public var facets: [String: [String: Int64]]?
        public var facetsStats: [String: Algolia.BrowseResponse.FacetsStats]?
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
        public var redirect: Algolia.BrowseResponse.Redirect?
        @Named("renderingContent")
        public var renderingContent: Algolia.RenderingContent?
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
        public var page: Int64?
        @Named("nbHits")
        public var nbHits: Int64?
        @Named("nbPages")
        public var nbPages: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        public var query: String?
        public var params: String?
        public var extensions: Algolia.ResponseExtensions?
        public var cursor: String?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            hits: [Algolia.Hit],
            abTestId: Int64? = nil,
            abTestVariantId: Int64? = nil,
            aroundLatLng: String? = nil,
            automaticRadius: String? = nil,
            exhaustive: Algolia.BrowseResponse.Exhaustive? = nil,
            appliedRules: [JSON]? = nil,
            exhaustiveFacetsCount: Bool? = nil,
            exhaustiveNbHits: Bool? = nil,
            exhaustiveTypo: Bool? = nil,
            facets: [String: [String: Int64]]? = nil,
            facetsStats: [String: Algolia.BrowseResponse.FacetsStats]? = nil,
            index: String? = nil,
            indexUsed: String? = nil,
            message: String? = nil,
            nbSortedHits: Int64? = nil,
            parsedQuery: String? = nil,
            processingTimeMs: Int64? = nil,
            processingTimingsMs: JSON? = nil,
            queryAfterRemoval: String? = nil,
            redirect: Algolia.BrowseResponse.Redirect? = nil,
            renderingContent: Algolia.RenderingContent? = nil,
            serverTimeMs: Int64? = nil,
            serverUsed: String? = nil,
            userData: JSON? = nil,
            queryId: String? = nil,
            automaticInsights: Bool? = nil,
            page: Int64? = nil,
            nbHits: Int64? = nil,
            nbPages: Int64? = nil,
            hitsPerPage: Int64? = nil,
            query: String? = nil,
            params: String? = nil,
            extensions: Algolia.ResponseExtensions? = nil,
            cursor: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.hits = hits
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
            self.page = page
            self.nbHits = nbHits
            self.nbPages = nbPages
            self.hitsPerPage = hitsPerPage
            self.query = query
            self.params = params
            self.extensions = extensions
            self.cursor = cursor
            self.additional = additional
        }
    }
}

extension Algolia.BrowseResponse {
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

extension Algolia.BrowseResponse {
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

extension Algolia.BrowseResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirect: Hashable, Sendable, JSON.Coded {
        public var index: [Algolia.RedirectRuleIndexMetadata]?

        public init(index: [Algolia.RedirectRuleIndexMetadata]? = nil) {
            self.index = index
        }
    }
}
