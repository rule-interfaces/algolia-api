import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchForFacets: Hashable, Sendable, JSON.Coded {
        public var facet: String
        @Named("indexName")
        public var indexName: String
        public let type: Algolia.SearchForFacets.TypeValue
        @Named("facetQuery")
        public var facetQuery: String?
        @Named("maxFacetHits")
        public var maxFacetHits: Int64?
        public var params: String?
        public var query: String?
        @Named("similarQuery")
        public var similarQuery: String?
        public var filters: String?
        @Named("facetFilters")
        public var facetFilters: Algolia.FacetFilters?
        @Named("optionalFilters")
        public var optionalFilters: Algolia.OptionalFilters?
        @Named("numericFilters")
        public var numericFilters: Algolia.NumericFilters?
        @Named("tagFilters")
        public var tagFilters: Algolia.TagFilters?
        @Named("sumOrFiltersScores")
        public var sumOrFiltersScores: Bool?
        @Named("restrictSearchableAttributes")
        public var restrictSearchableAttributes: [String]?
        public var facets: [String]?
        @Named("facetingAfterDistinct")
        public var facetingAfterDistinct: Bool?
        public var page: Int64?
        public var offset: Int64?
        public var length: Int64?
        @Named("aroundLatLng")
        public var aroundLatLng: String?
        @Named("aroundLatLngViaIP")
        public var aroundLatLngViaIp: Bool?
        @Named("aroundRadius")
        public var aroundRadius: Algolia.AroundRadius?
        @Named("aroundPrecision")
        public var aroundPrecision: Algolia.AroundPrecision?
        @Named("minimumAroundRadius")
        public var minimumAroundRadius: Int64?
        @Named("insideBoundingBox")
        public var insideBoundingBox: Algolia.InsideBoundingBox?
        @Named("insidePolygon")
        public var insidePolygon: [[Double]]?
        @Named("naturalLanguages")
        public var naturalLanguages: [Algolia.SearchForFacets.NaturalLanguages]?
        @Named("ruleContexts")
        public var ruleContexts: [String]?
        @Named("personalizationImpact")
        public var personalizationImpact: Int64?
        @Named("userToken")
        public var userToken: String?
        @Named("getRankingInfo")
        public var getRankingInfo: Bool?
        public var synonyms: Bool?
        @Named("clickAnalytics")
        public var clickAnalytics: Bool?
        public var analytics: Bool?
        @Named("analyticsTags")
        public var analyticsTags: [String]?
        @Named("percentileComputation")
        public var percentileComputation: Bool?
        @Named("enableABTest")
        public var enableAbTest: Bool?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?
        public var ranking: [String]?
        @Named("relevancyStrictness")
        public var relevancyStrictness: Int64?
        @Named("attributesToHighlight")
        public var attributesToHighlight: [String]?
        @Named("attributesToSnippet")
        public var attributesToSnippet: [String]?
        @Named("highlightPreTag")
        public var highlightPreTag: String?
        @Named("highlightPostTag")
        public var highlightPostTag: String?
        @Named("snippetEllipsisText")
        public var snippetEllipsisText: String?
        @Named("restrictHighlightAndSnippetArrays")
        public var restrictHighlightAndSnippetArrays: Bool?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        @Named("minWordSizefor1Typo")
        public var minWordSizefor1Typo: Int64?
        @Named("minWordSizefor2Typos")
        public var minWordSizefor2Typos: Int64?
        @Named("typoTolerance")
        public var typoTolerance: Algolia.TypoTolerance?
        @Named("allowTyposOnNumericTokens")
        public var allowTyposOnNumericTokens: Bool?
        @Named("disableTypoToleranceOnAttributes")
        public var disableTypoToleranceOnAttributes: [String]?
        @Named("ignorePlurals")
        public var ignorePlurals: Algolia.IgnorePlurals?
        @Named("removeStopWords")
        public var removeStopWords: Algolia.RemoveStopWords?
        @Named("queryLanguages")
        public var queryLanguages: [Algolia.SearchForFacets.QueryLanguages]?
        @Named("decompoundQuery")
        public var decompoundQuery: Bool?
        @Named("enableRules")
        public var enableRules: Bool?
        @Named("enablePersonalization")
        public var enablePersonalization: Bool?
        @Named("queryType")
        public var queryType: Algolia.SearchForFacets.QueryType?
        @Named("removeWordsIfNoResults")
        public var removeWordsIfNoResults: Algolia.SearchForFacets.RemoveWordsIfNoResults?
        public var mode: Algolia.SearchForFacets.Mode?
        @Named("semanticSearch")
        public var semanticSearch: Algolia.SemanticSearch?
        @Named("advancedSyntax")
        public var advancedSyntax: Bool?
        @Named("optionalWords")
        public var optionalWords: Algolia.OptionalWords?
        @Named("disableExactOnAttributes")
        public var disableExactOnAttributes: [String]?
        @Named("exactOnSingleWordQuery")
        public var exactOnSingleWordQuery: Algolia.SearchForFacets.ExactOnSingleWordQuery?
        @Named("alternativesAsExact")
        public var alternativesAsExact: [Algolia.SearchForFacets.AlternativesAsExact]?
        @Named("advancedSyntaxFeatures")
        public var advancedSyntaxFeatures: [Algolia.SearchForFacets.AdvancedSyntaxFeatures]?
        public var distinct: Algolia.Distinct?
        @Named("replaceSynonymsInHighlight")
        public var replaceSynonymsInHighlight: Bool?
        @Named("minProximity")
        public var minProximity: Int64?
        @Named("responseFields")
        public var responseFields: [String]?
        @Named("maxValuesPerFacet")
        public var maxValuesPerFacet: Int64?
        @Named("sortFacetValuesBy")
        public var sortFacetValuesBy: String?
        @Named("attributeCriteriaComputedByMinProximity")
        public var attributeCriteriaComputedByMinProximity: Bool?
        @Named("attributeCriteriaComputedBy")
        public var attributeCriteriaComputedBy: Algolia.SearchForFacets.AttributeCriteriaComputedBy?
        @Named("renderingContent")
        public var renderingContent: Algolia.RenderingContent?
        @Named("enableReRanking")
        public var enableReRanking: Bool?
        @Named("reRankingApplyFilter")
        public var reRankingApplyFilter: Algolia.ReRankingApplyFilter?
        @Named("allowReRankingOnPersonalization")
        public var allowReRankingOnPersonalization: Bool?
        @Named("disableNeuralSearch")
        public var disableNeuralSearch: Bool?

        @inline(never)
        public init(
            facet: String,
            indexName: String,
            facetQuery: String? = nil,
            maxFacetHits: Int64? = nil,
            params: String? = nil,
            query: String? = nil,
            similarQuery: String? = nil,
            filters: String? = nil,
            facetFilters: Algolia.FacetFilters? = nil,
            optionalFilters: Algolia.OptionalFilters? = nil,
            numericFilters: Algolia.NumericFilters? = nil,
            tagFilters: Algolia.TagFilters? = nil,
            sumOrFiltersScores: Bool? = nil,
            restrictSearchableAttributes: [String]? = nil,
            facets: [String]? = nil,
            facetingAfterDistinct: Bool? = nil,
            page: Int64? = nil,
            offset: Int64? = nil,
            length: Int64? = nil,
            aroundLatLng: String? = nil,
            aroundLatLngViaIp: Bool? = nil,
            aroundRadius: Algolia.AroundRadius? = nil,
            aroundPrecision: Algolia.AroundPrecision? = nil,
            minimumAroundRadius: Int64? = nil,
            insideBoundingBox: Algolia.InsideBoundingBox? = nil,
            insidePolygon: [[Double]]? = nil,
            naturalLanguages: [Algolia.SearchForFacets.NaturalLanguages]? = nil,
            ruleContexts: [String]? = nil,
            personalizationImpact: Int64? = nil,
            userToken: String? = nil,
            getRankingInfo: Bool? = nil,
            synonyms: Bool? = nil,
            clickAnalytics: Bool? = nil,
            analytics: Bool? = nil,
            analyticsTags: [String]? = nil,
            percentileComputation: Bool? = nil,
            enableAbTest: Bool? = nil,
            attributesToRetrieve: [String]? = nil,
            ranking: [String]? = nil,
            relevancyStrictness: Int64? = nil,
            attributesToHighlight: [String]? = nil,
            attributesToSnippet: [String]? = nil,
            highlightPreTag: String? = nil,
            highlightPostTag: String? = nil,
            snippetEllipsisText: String? = nil,
            restrictHighlightAndSnippetArrays: Bool? = nil,
            hitsPerPage: Int64? = nil,
            minWordSizefor1Typo: Int64? = nil,
            minWordSizefor2Typos: Int64? = nil,
            typoTolerance: Algolia.TypoTolerance? = nil,
            allowTyposOnNumericTokens: Bool? = nil,
            disableTypoToleranceOnAttributes: [String]? = nil,
            ignorePlurals: Algolia.IgnorePlurals? = nil,
            removeStopWords: Algolia.RemoveStopWords? = nil,
            queryLanguages: [Algolia.SearchForFacets.QueryLanguages]? = nil,
            decompoundQuery: Bool? = nil,
            enableRules: Bool? = nil,
            enablePersonalization: Bool? = nil,
            queryType: Algolia.SearchForFacets.QueryType? = nil,
            removeWordsIfNoResults: Algolia.SearchForFacets.RemoveWordsIfNoResults? = nil,
            mode: Algolia.SearchForFacets.Mode? = nil,
            semanticSearch: Algolia.SemanticSearch? = nil,
            advancedSyntax: Bool? = nil,
            optionalWords: Algolia.OptionalWords? = nil,
            disableExactOnAttributes: [String]? = nil,
            exactOnSingleWordQuery: Algolia.SearchForFacets.ExactOnSingleWordQuery? = nil,
            alternativesAsExact: [Algolia.SearchForFacets.AlternativesAsExact]? = nil,
            advancedSyntaxFeatures: [Algolia.SearchForFacets.AdvancedSyntaxFeatures]? = nil,
            distinct: Algolia.Distinct? = nil,
            replaceSynonymsInHighlight: Bool? = nil,
            minProximity: Int64? = nil,
            responseFields: [String]? = nil,
            maxValuesPerFacet: Int64? = nil,
            sortFacetValuesBy: String? = nil,
            attributeCriteriaComputedByMinProximity: Bool? = nil,
            attributeCriteriaComputedBy: Algolia.SearchForFacets.AttributeCriteriaComputedBy? = nil,
            renderingContent: Algolia.RenderingContent? = nil,
            enableReRanking: Bool? = nil,
            reRankingApplyFilter: Algolia.ReRankingApplyFilter? = nil,
            allowReRankingOnPersonalization: Bool? = nil,
            disableNeuralSearch: Bool? = nil
        ) {
            self.facet = facet
            self.indexName = indexName
            self.facetQuery = facetQuery
            self.maxFacetHits = maxFacetHits
            self.params = params
            self.query = query
            self.similarQuery = similarQuery
            self.filters = filters
            self.facetFilters = facetFilters
            self.optionalFilters = optionalFilters
            self.numericFilters = numericFilters
            self.tagFilters = tagFilters
            self.sumOrFiltersScores = sumOrFiltersScores
            self.restrictSearchableAttributes = restrictSearchableAttributes
            self.facets = facets
            self.facetingAfterDistinct = facetingAfterDistinct
            self.page = page
            self.offset = offset
            self.length = length
            self.aroundLatLng = aroundLatLng
            self.aroundLatLngViaIp = aroundLatLngViaIp
            self.aroundRadius = aroundRadius
            self.aroundPrecision = aroundPrecision
            self.minimumAroundRadius = minimumAroundRadius
            self.insideBoundingBox = insideBoundingBox
            self.insidePolygon = insidePolygon
            self.naturalLanguages = naturalLanguages
            self.ruleContexts = ruleContexts
            self.personalizationImpact = personalizationImpact
            self.userToken = userToken
            self.getRankingInfo = getRankingInfo
            self.synonyms = synonyms
            self.clickAnalytics = clickAnalytics
            self.analytics = analytics
            self.analyticsTags = analyticsTags
            self.percentileComputation = percentileComputation
            self.enableAbTest = enableAbTest
            self.attributesToRetrieve = attributesToRetrieve
            self.ranking = ranking
            self.relevancyStrictness = relevancyStrictness
            self.attributesToHighlight = attributesToHighlight
            self.attributesToSnippet = attributesToSnippet
            self.highlightPreTag = highlightPreTag
            self.highlightPostTag = highlightPostTag
            self.snippetEllipsisText = snippetEllipsisText
            self.restrictHighlightAndSnippetArrays = restrictHighlightAndSnippetArrays
            self.hitsPerPage = hitsPerPage
            self.minWordSizefor1Typo = minWordSizefor1Typo
            self.minWordSizefor2Typos = minWordSizefor2Typos
            self.typoTolerance = typoTolerance
            self.allowTyposOnNumericTokens = allowTyposOnNumericTokens
            self.disableTypoToleranceOnAttributes = disableTypoToleranceOnAttributes
            self.ignorePlurals = ignorePlurals
            self.removeStopWords = removeStopWords
            self.queryLanguages = queryLanguages
            self.decompoundQuery = decompoundQuery
            self.enableRules = enableRules
            self.enablePersonalization = enablePersonalization
            self.queryType = queryType
            self.removeWordsIfNoResults = removeWordsIfNoResults
            self.mode = mode
            self.semanticSearch = semanticSearch
            self.advancedSyntax = advancedSyntax
            self.optionalWords = optionalWords
            self.disableExactOnAttributes = disableExactOnAttributes
            self.exactOnSingleWordQuery = exactOnSingleWordQuery
            self.alternativesAsExact = alternativesAsExact
            self.advancedSyntaxFeatures = advancedSyntaxFeatures
            self.distinct = distinct
            self.replaceSynonymsInHighlight = replaceSynonymsInHighlight
            self.minProximity = minProximity
            self.responseFields = responseFields
            self.maxValuesPerFacet = maxValuesPerFacet
            self.sortFacetValuesBy = sortFacetValuesBy
            self.attributeCriteriaComputedByMinProximity = attributeCriteriaComputedByMinProximity
            self.attributeCriteriaComputedBy = attributeCriteriaComputedBy
            self.renderingContent = renderingContent
            self.enableReRanking = enableReRanking
            self.reRankingApplyFilter = reRankingApplyFilter
            self.allowReRankingOnPersonalization = allowReRankingOnPersonalization
            self.disableNeuralSearch = disableNeuralSearch
            self.type = .facet
        }

        private init(
            facet: String,
            indexName: String,
            type: Algolia.SearchForFacets.TypeValue,
            facetQuery: String?,
            maxFacetHits: Int64?,
            params: String?,
            query: String?,
            similarQuery: String?,
            filters: String?,
            facetFilters: Algolia.FacetFilters?,
            optionalFilters: Algolia.OptionalFilters?,
            numericFilters: Algolia.NumericFilters?,
            tagFilters: Algolia.TagFilters?,
            sumOrFiltersScores: Bool?,
            restrictSearchableAttributes: [String]?,
            facets: [String]?,
            facetingAfterDistinct: Bool?,
            page: Int64?,
            offset: Int64?,
            length: Int64?,
            aroundLatLng: String?,
            aroundLatLngViaIp: Bool?,
            aroundRadius: Algolia.AroundRadius?,
            aroundPrecision: Algolia.AroundPrecision?,
            minimumAroundRadius: Int64?,
            insideBoundingBox: Algolia.InsideBoundingBox?,
            insidePolygon: [[Double]]?,
            naturalLanguages: [Algolia.SearchForFacets.NaturalLanguages]?,
            ruleContexts: [String]?,
            personalizationImpact: Int64?,
            userToken: String?,
            getRankingInfo: Bool?,
            synonyms: Bool?,
            clickAnalytics: Bool?,
            analytics: Bool?,
            analyticsTags: [String]?,
            percentileComputation: Bool?,
            enableAbTest: Bool?,
            attributesToRetrieve: [String]?,
            ranking: [String]?,
            relevancyStrictness: Int64?,
            attributesToHighlight: [String]?,
            attributesToSnippet: [String]?,
            highlightPreTag: String?,
            highlightPostTag: String?,
            snippetEllipsisText: String?,
            restrictHighlightAndSnippetArrays: Bool?,
            hitsPerPage: Int64?,
            minWordSizefor1Typo: Int64?,
            minWordSizefor2Typos: Int64?,
            typoTolerance: Algolia.TypoTolerance?,
            allowTyposOnNumericTokens: Bool?,
            disableTypoToleranceOnAttributes: [String]?,
            ignorePlurals: Algolia.IgnorePlurals?,
            removeStopWords: Algolia.RemoveStopWords?,
            queryLanguages: [Algolia.SearchForFacets.QueryLanguages]?,
            decompoundQuery: Bool?,
            enableRules: Bool?,
            enablePersonalization: Bool?,
            queryType: Algolia.SearchForFacets.QueryType?,
            removeWordsIfNoResults: Algolia.SearchForFacets.RemoveWordsIfNoResults?,
            mode: Algolia.SearchForFacets.Mode?,
            semanticSearch: Algolia.SemanticSearch?,
            advancedSyntax: Bool?,
            optionalWords: Algolia.OptionalWords?,
            disableExactOnAttributes: [String]?,
            exactOnSingleWordQuery: Algolia.SearchForFacets.ExactOnSingleWordQuery?,
            alternativesAsExact: [Algolia.SearchForFacets.AlternativesAsExact]?,
            advancedSyntaxFeatures: [Algolia.SearchForFacets.AdvancedSyntaxFeatures]?,
            distinct: Algolia.Distinct?,
            replaceSynonymsInHighlight: Bool?,
            minProximity: Int64?,
            responseFields: [String]?,
            maxValuesPerFacet: Int64?,
            sortFacetValuesBy: String?,
            attributeCriteriaComputedByMinProximity: Bool?,
            attributeCriteriaComputedBy: Algolia.SearchForFacets.AttributeCriteriaComputedBy?,
            renderingContent: Algolia.RenderingContent?,
            enableReRanking: Bool?,
            reRankingApplyFilter: Algolia.ReRankingApplyFilter?,
            allowReRankingOnPersonalization: Bool?,
            disableNeuralSearch: Bool?
        ) {
            self.facet = facet
            self.indexName = indexName
            self.type = type
            self.facetQuery = facetQuery
            self.maxFacetHits = maxFacetHits
            self.params = params
            self.query = query
            self.similarQuery = similarQuery
            self.filters = filters
            self.facetFilters = facetFilters
            self.optionalFilters = optionalFilters
            self.numericFilters = numericFilters
            self.tagFilters = tagFilters
            self.sumOrFiltersScores = sumOrFiltersScores
            self.restrictSearchableAttributes = restrictSearchableAttributes
            self.facets = facets
            self.facetingAfterDistinct = facetingAfterDistinct
            self.page = page
            self.offset = offset
            self.length = length
            self.aroundLatLng = aroundLatLng
            self.aroundLatLngViaIp = aroundLatLngViaIp
            self.aroundRadius = aroundRadius
            self.aroundPrecision = aroundPrecision
            self.minimumAroundRadius = minimumAroundRadius
            self.insideBoundingBox = insideBoundingBox
            self.insidePolygon = insidePolygon
            self.naturalLanguages = naturalLanguages
            self.ruleContexts = ruleContexts
            self.personalizationImpact = personalizationImpact
            self.userToken = userToken
            self.getRankingInfo = getRankingInfo
            self.synonyms = synonyms
            self.clickAnalytics = clickAnalytics
            self.analytics = analytics
            self.analyticsTags = analyticsTags
            self.percentileComputation = percentileComputation
            self.enableAbTest = enableAbTest
            self.attributesToRetrieve = attributesToRetrieve
            self.ranking = ranking
            self.relevancyStrictness = relevancyStrictness
            self.attributesToHighlight = attributesToHighlight
            self.attributesToSnippet = attributesToSnippet
            self.highlightPreTag = highlightPreTag
            self.highlightPostTag = highlightPostTag
            self.snippetEllipsisText = snippetEllipsisText
            self.restrictHighlightAndSnippetArrays = restrictHighlightAndSnippetArrays
            self.hitsPerPage = hitsPerPage
            self.minWordSizefor1Typo = minWordSizefor1Typo
            self.minWordSizefor2Typos = minWordSizefor2Typos
            self.typoTolerance = typoTolerance
            self.allowTyposOnNumericTokens = allowTyposOnNumericTokens
            self.disableTypoToleranceOnAttributes = disableTypoToleranceOnAttributes
            self.ignorePlurals = ignorePlurals
            self.removeStopWords = removeStopWords
            self.queryLanguages = queryLanguages
            self.decompoundQuery = decompoundQuery
            self.enableRules = enableRules
            self.enablePersonalization = enablePersonalization
            self.queryType = queryType
            self.removeWordsIfNoResults = removeWordsIfNoResults
            self.mode = mode
            self.semanticSearch = semanticSearch
            self.advancedSyntax = advancedSyntax
            self.optionalWords = optionalWords
            self.disableExactOnAttributes = disableExactOnAttributes
            self.exactOnSingleWordQuery = exactOnSingleWordQuery
            self.alternativesAsExact = alternativesAsExact
            self.advancedSyntaxFeatures = advancedSyntaxFeatures
            self.distinct = distinct
            self.replaceSynonymsInHighlight = replaceSynonymsInHighlight
            self.minProximity = minProximity
            self.responseFields = responseFields
            self.maxValuesPerFacet = maxValuesPerFacet
            self.sortFacetValuesBy = sortFacetValuesBy
            self.attributeCriteriaComputedByMinProximity = attributeCriteriaComputedByMinProximity
            self.attributeCriteriaComputedBy = attributeCriteriaComputedBy
            self.renderingContent = renderingContent
            self.enableReRanking = enableReRanking
            self.reRankingApplyFilter = reRankingApplyFilter
            self.allowReRankingOnPersonalization = allowReRankingOnPersonalization
            self.disableNeuralSearch = disableNeuralSearch
        }
    }
}

extension Algolia.SearchForFacets.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.SearchForFacets.NaturalLanguages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "af": .af
            case "ar": .ar
            case "az": .az
            case "bg": .bg
            case "bn": .bn
            case "ca": .ca
            case "cs": .cs
            case "cy": .cy
            case "da": .da
            case "de": .de
            case "el": .el
            case "en": .en
            case "eo": .eo
            case "es": .es
            case "et": .et
            case "eu": .eu
            case "fa": .fa
            case "fi": .fi
            case "fo": .fo
            case "fr": .fr
            case "ga": .ga
            case "gl": .gl
            case "he": .he
            case "hi": .hi
            case "hu": .hu
            case "hy": .hy
            case "id": .id
            case "is": .`is`
            case "it": .it
            case "ja": .ja
            case "ka": .ka
            case "kk": .kk
            case "ko": .ko
            case "ku": .ku
            case "ky": .ky
            case "lt": .lt
            case "lv": .lv
            case "mi": .mi
            case "mn": .mn
            case "mr": .mr
            case "ms": .ms
            case "mt": .mt
            case "nb": .nb
            case "nl": .nl
            case "no": .no
            case "ns": .ns
            case "pl": .pl
            case "ps": .ps
            case "pt": .pt
            case "pt-br": .ptBr
            case "qu": .qu
            case "ro": .ro
            case "ru": .ru
            case "sk": .sk
            case "sq": .sq
            case "sv": .sv
            case "sw": .sw
            case "ta": .ta
            case "te": .te
            case "th": .th
            case "tl": .tl
            case "tn": .tn
            case "tr": .tr
            case "tt": .tt
            case "uk": .uk
            case "ur": .ur
            case "uz": .uz
            case "zh": .zh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .af: "af"
        case .ar: "ar"
        case .az: "az"
        case .bg: "bg"
        case .bn: "bn"
        case .ca: "ca"
        case .cs: "cs"
        case .cy: "cy"
        case .da: "da"
        case .de: "de"
        case .el: "el"
        case .en: "en"
        case .eo: "eo"
        case .es: "es"
        case .et: "et"
        case .eu: "eu"
        case .fa: "fa"
        case .fi: "fi"
        case .fo: "fo"
        case .fr: "fr"
        case .ga: "ga"
        case .gl: "gl"
        case .he: "he"
        case .hi: "hi"
        case .hu: "hu"
        case .hy: "hy"
        case .id: "id"
        case .`is`: "is"
        case .it: "it"
        case .ja: "ja"
        case .ka: "ka"
        case .kk: "kk"
        case .ko: "ko"
        case .ku: "ku"
        case .ky: "ky"
        case .lt: "lt"
        case .lv: "lv"
        case .mi: "mi"
        case .mn: "mn"
        case .mr: "mr"
        case .ms: "ms"
        case .mt: "mt"
        case .nb: "nb"
        case .nl: "nl"
        case .no: "no"
        case .ns: "ns"
        case .pl: "pl"
        case .ps: "ps"
        case .pt: "pt"
        case .ptBr: "pt-br"
        case .qu: "qu"
        case .ro: "ro"
        case .ru: "ru"
        case .sk: "sk"
        case .sq: "sq"
        case .sv: "sv"
        case .sw: "sw"
        case .ta: "ta"
        case .te: "te"
        case .th: "th"
        case .tl: "tl"
        case .tn: "tn"
        case .tr: "tr"
        case .tt: "tt"
        case .uk: "uk"
        case .ur: "ur"
        case .uz: "uz"
        case .zh: "zh"
        case .other(let value): value
        }
    }
}

extension Algolia.SearchForFacets.QueryLanguages {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "af": .af
            case "ar": .ar
            case "az": .az
            case "bg": .bg
            case "bn": .bn
            case "ca": .ca
            case "cs": .cs
            case "cy": .cy
            case "da": .da
            case "de": .de
            case "el": .el
            case "en": .en
            case "eo": .eo
            case "es": .es
            case "et": .et
            case "eu": .eu
            case "fa": .fa
            case "fi": .fi
            case "fo": .fo
            case "fr": .fr
            case "ga": .ga
            case "gl": .gl
            case "he": .he
            case "hi": .hi
            case "hu": .hu
            case "hy": .hy
            case "id": .id
            case "is": .`is`
            case "it": .it
            case "ja": .ja
            case "ka": .ka
            case "kk": .kk
            case "ko": .ko
            case "ku": .ku
            case "ky": .ky
            case "lt": .lt
            case "lv": .lv
            case "mi": .mi
            case "mn": .mn
            case "mr": .mr
            case "ms": .ms
            case "mt": .mt
            case "nb": .nb
            case "nl": .nl
            case "no": .no
            case "ns": .ns
            case "pl": .pl
            case "ps": .ps
            case "pt": .pt
            case "pt-br": .ptBr
            case "qu": .qu
            case "ro": .ro
            case "ru": .ru
            case "sk": .sk
            case "sq": .sq
            case "sv": .sv
            case "sw": .sw
            case "ta": .ta
            case "te": .te
            case "th": .th
            case "tl": .tl
            case "tn": .tn
            case "tr": .tr
            case "tt": .tt
            case "uk": .uk
            case "ur": .ur
            case "uz": .uz
            case "zh": .zh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .af: "af"
        case .ar: "ar"
        case .az: "az"
        case .bg: "bg"
        case .bn: "bn"
        case .ca: "ca"
        case .cs: "cs"
        case .cy: "cy"
        case .da: "da"
        case .de: "de"
        case .el: "el"
        case .en: "en"
        case .eo: "eo"
        case .es: "es"
        case .et: "et"
        case .eu: "eu"
        case .fa: "fa"
        case .fi: "fi"
        case .fo: "fo"
        case .fr: "fr"
        case .ga: "ga"
        case .gl: "gl"
        case .he: "he"
        case .hi: "hi"
        case .hu: "hu"
        case .hy: "hy"
        case .id: "id"
        case .`is`: "is"
        case .it: "it"
        case .ja: "ja"
        case .ka: "ka"
        case .kk: "kk"
        case .ko: "ko"
        case .ku: "ku"
        case .ky: "ky"
        case .lt: "lt"
        case .lv: "lv"
        case .mi: "mi"
        case .mn: "mn"
        case .mr: "mr"
        case .ms: "ms"
        case .mt: "mt"
        case .nb: "nb"
        case .nl: "nl"
        case .no: "no"
        case .ns: "ns"
        case .pl: "pl"
        case .ps: "ps"
        case .pt: "pt"
        case .ptBr: "pt-br"
        case .qu: "qu"
        case .ro: "ro"
        case .ru: "ru"
        case .sk: "sk"
        case .sq: "sq"
        case .sv: "sv"
        case .sw: "sw"
        case .ta: "ta"
        case .te: "te"
        case .th: "th"
        case .tl: "tl"
        case .tn: "tn"
        case .tr: "tr"
        case .tt: "tt"
        case .uk: "uk"
        case .ur: "ur"
        case .uz: "uz"
        case .zh: "zh"
        case .other(let value): value
        }
    }
}

extension Algolia.SearchForFacets.QueryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prefixLast": .prefixLast
            case "prefixAll": .prefixAll
            case "prefixNone": .prefixNone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prefixLast: "prefixLast"
        case .prefixAll: "prefixAll"
        case .prefixNone: "prefixNone"
        case .other(let value): value
        }
    }
}

extension Algolia.SearchForFacets.RemoveWordsIfNoResults {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "lastWords": .lastWords
            case "firstWords": .firstWords
            case "allOptional": .allOptional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .lastWords: "lastWords"
        case .firstWords: "firstWords"
        case .allOptional: "allOptional"
        case .other(let value): value
        }
    }
}

extension Algolia.SearchForFacets.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "neuralSearch": .neuralSearch
            case "keywordSearch": .keywordSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .neuralSearch: "neuralSearch"
        case .keywordSearch: "keywordSearch"
        case .other(let value): value
        }
    }
}

extension Algolia.SearchForFacets.ExactOnSingleWordQuery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "attribute": .attribute
            case "none": .none
            case "word": .word
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attribute: "attribute"
        case .none: "none"
        case .word: "word"
        case .other(let value): value
        }
    }
}

extension Algolia.SearchForFacets.AlternativesAsExact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ignorePlurals": .ignorePlurals
            case "singleWordSynonym": .singleWordSynonym
            case "multiWordsSynonym": .multiWordsSynonym
            case "ignoreConjugations": .ignoreConjugations
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ignorePlurals: "ignorePlurals"
        case .singleWordSynonym: "singleWordSynonym"
        case .multiWordsSynonym: "multiWordsSynonym"
        case .ignoreConjugations: "ignoreConjugations"
        case .other(let value): value
        }
    }
}

extension Algolia.SearchForFacets.AdvancedSyntaxFeatures {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exactPhrase": .exactPhrase
            case "excludeWords": .excludeWords
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exactPhrase: "exactPhrase"
        case .excludeWords: "excludeWords"
        case .other(let value): value
        }
    }
}

extension Algolia.SearchForFacets.AttributeCriteriaComputedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minProximity": .minProximity
            case "best": .best
            case "sum": .sum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minProximity: "minProximity"
        case .best: "best"
        case .sum: "sum"
        case .other(let value): value
        }
    }
}

extension Algolia.SearchForFacets {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case facet
    }
}

extension Algolia.SearchForFacets {
    public enum NaturalLanguages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case af
        case ar
        case az
        case bg
        case bn
        case ca
        case cs
        case cy
        case da
        case de
        case el
        case en
        case eo
        case es
        case et
        case eu
        case fa
        case fi
        case fo
        case fr
        case ga
        case gl
        case he
        case hi
        case hu
        case hy
        case id
        case `is`
        case it
        case ja
        case ka
        case kk
        case ko
        case ku
        case ky
        case lt
        case lv
        case mi
        case mn
        case mr
        case ms
        case mt
        case nb
        case nl
        case no
        case ns
        case pl
        case ps
        case pt
        case ptBr
        case qu
        case ro
        case ru
        case sk
        case sq
        case sv
        case sw
        case ta
        case te
        case th
        case tl
        case tn
        case tr
        case tt
        case uk
        case ur
        case uz
        case zh
        case other(String)
    }
}

extension Algolia.SearchForFacets {
    public enum QueryLanguages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case af
        case ar
        case az
        case bg
        case bn
        case ca
        case cs
        case cy
        case da
        case de
        case el
        case en
        case eo
        case es
        case et
        case eu
        case fa
        case fi
        case fo
        case fr
        case ga
        case gl
        case he
        case hi
        case hu
        case hy
        case id
        case `is`
        case it
        case ja
        case ka
        case kk
        case ko
        case ku
        case ky
        case lt
        case lv
        case mi
        case mn
        case mr
        case ms
        case mt
        case nb
        case nl
        case no
        case ns
        case pl
        case ps
        case pt
        case ptBr
        case qu
        case ro
        case ru
        case sk
        case sq
        case sv
        case sw
        case ta
        case te
        case th
        case tl
        case tn
        case tr
        case tt
        case uk
        case ur
        case uz
        case zh
        case other(String)
    }
}

extension Algolia.SearchForFacets {
    public enum QueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefixLast
        case prefixAll
        case prefixNone
        case other(String)
    }
}

extension Algolia.SearchForFacets {
    public enum RemoveWordsIfNoResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lastWords
        case firstWords
        case allOptional
        case other(String)
    }
}

extension Algolia.SearchForFacets {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case neuralSearch
        case keywordSearch
        case other(String)
    }
}

extension Algolia.SearchForFacets {
    public enum ExactOnSingleWordQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attribute
        case none
        case word
        case other(String)
    }
}

extension Algolia.SearchForFacets {
    public enum AlternativesAsExact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignorePlurals
        case singleWordSynonym
        case multiWordsSynonym
        case ignoreConjugations
        case other(String)
    }
}

extension Algolia.SearchForFacets {
    public enum AdvancedSyntaxFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exactPhrase
        case excludeWords
        case other(String)
    }
}

extension Algolia.SearchForFacets {
    public enum AttributeCriteriaComputedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minProximity
        case best
        case sum
        case other(String)
    }
}
