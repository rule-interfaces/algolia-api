import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendSearchParams: Hashable, Sendable, JSON.Coded {
        @Named("similarQuery")
        public var similarQuery: String?
        public var filters: String?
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
        public var naturalLanguages: [Algolia.RecommendSearchParams.NaturalLanguages]?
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
        public var query: String?
        @Named("attributesForFaceting")
        public var attributesForFaceting: [String]?
        public var replicas: [String]?
        @Named("paginationLimitedTo")
        public var paginationLimitedTo: Int64?
        @Named("unretrievableAttributes")
        public var unretrievableAttributes: [String]?
        @Named("disableTypoToleranceOnWords")
        public var disableTypoToleranceOnWords: [String]?
        @Named("attributesToTransliterate")
        public var attributesToTransliterate: [String]?
        @Named("camelCaseAttributes")
        public var camelCaseAttributes: [String]?
        @Named("decompoundedAttributes")
        public var decompoundedAttributes: JSON?
        @Named("indexLanguages")
        public var indexLanguages: [Algolia.RecommendSearchParams.IndexLanguages]?
        @Named("disablePrefixOnAttributes")
        public var disablePrefixOnAttributes: [String]?
        @Named("allowCompressionOfIntegerArray")
        public var allowCompressionOfIntegerArray: Bool?
        @Named("numericAttributesForFiltering")
        public var numericAttributesForFiltering: [String]?
        @Named("separatorsToIndex")
        public var separatorsToIndex: String?
        @Named("searchableAttributes")
        public var searchableAttributes: [String]?
        @Named("userData")
        public var userData: JSON?
        @Named("customNormalization")
        public var customNormalization: [String: [String: String]]?
        @Named("attributeForDistinct")
        public var attributeForDistinct: String?
        @Named("maxFacetHits")
        public var maxFacetHits: Int64?
        @Named("keepDiacriticsOnCharacters")
        public var keepDiacriticsOnCharacters: String?
        @Named("customRanking")
        public var customRanking: [String]?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?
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
        public var queryLanguages: [Algolia.RecommendSearchParams.QueryLanguages]?
        @Named("decompoundQuery")
        public var decompoundQuery: Bool?
        @Named("enablePersonalization")
        public var enablePersonalization: Bool?
        @Named("queryType")
        public var queryType: Algolia.RecommendSearchParams.QueryType?
        @Named("removeWordsIfNoResults")
        public var removeWordsIfNoResults: Algolia.RecommendSearchParams.RemoveWordsIfNoResults?
        @Named("advancedSyntax")
        public var advancedSyntax: Bool?
        @Named("optionalWords")
        public var optionalWords: Algolia.OptionalWords?
        @Named("disableExactOnAttributes")
        public var disableExactOnAttributes: [String]?
        @Named("exactOnSingleWordQuery")
        public var exactOnSingleWordQuery: Algolia.RecommendSearchParams.ExactOnSingleWordQuery?
        @Named("alternativesAsExact")
        public var alternativesAsExact: [Algolia.RecommendSearchParams.AlternativesAsExact]?
        @Named("advancedSyntaxFeatures")
        public var advancedSyntaxFeatures: [Algolia.RecommendSearchParams.AdvancedSyntaxFeatures]?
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
        @Named("renderingContent")
        public var renderingContent: Algolia.RecommendRenderingContent?
        @Named("enableReRanking")
        public var enableReRanking: Bool?
        @Named("reRankingApplyFilter")
        public var reRankingApplyFilter: Algolia.ReRankingApplyFilter?
        @Named("enableRules")
        public var enableRules: Bool?

        @inline(never)
        public init(
            similarQuery: String? = nil,
            filters: String? = nil,
            optionalFilters: Algolia.OptionalFilters? = nil,
            numericFilters: Algolia.NumericFilters? = nil,
            tagFilters: Algolia.TagFilters? = nil,
            sumOrFiltersScores: Bool? = nil,
            restrictSearchableAttributes: [String]? = nil,
            facets: [String]? = nil,
            facetingAfterDistinct: Bool? = nil,
            aroundLatLng: String? = nil,
            aroundLatLngViaIp: Bool? = nil,
            aroundRadius: Algolia.AroundRadius? = nil,
            aroundPrecision: Algolia.AroundPrecision? = nil,
            minimumAroundRadius: Int64? = nil,
            insideBoundingBox: Algolia.InsideBoundingBox? = nil,
            insidePolygon: [[Double]]? = nil,
            naturalLanguages: [Algolia.RecommendSearchParams.NaturalLanguages]? = nil,
            ruleContexts: [String]? = nil,
            personalizationImpact: Int64? = nil,
            userToken: String? = nil,
            getRankingInfo: Bool? = nil,
            synonyms: Bool? = nil,
            clickAnalytics: Bool? = nil,
            analytics: Bool? = nil,
            analyticsTags: [String]? = nil,
            percentileComputation: Bool? = nil,
            query: String? = nil,
            attributesForFaceting: [String]? = nil,
            replicas: [String]? = nil,
            paginationLimitedTo: Int64? = nil,
            unretrievableAttributes: [String]? = nil,
            disableTypoToleranceOnWords: [String]? = nil,
            attributesToTransliterate: [String]? = nil,
            camelCaseAttributes: [String]? = nil,
            decompoundedAttributes: JSON? = nil,
            indexLanguages: [Algolia.RecommendSearchParams.IndexLanguages]? = nil,
            disablePrefixOnAttributes: [String]? = nil,
            allowCompressionOfIntegerArray: Bool? = nil,
            numericAttributesForFiltering: [String]? = nil,
            separatorsToIndex: String? = nil,
            searchableAttributes: [String]? = nil,
            userData: JSON? = nil,
            customNormalization: [String: [String: String]]? = nil,
            attributeForDistinct: String? = nil,
            maxFacetHits: Int64? = nil,
            keepDiacriticsOnCharacters: String? = nil,
            customRanking: [String]? = nil,
            attributesToRetrieve: [String]? = nil,
            relevancyStrictness: Int64? = nil,
            attributesToHighlight: [String]? = nil,
            attributesToSnippet: [String]? = nil,
            highlightPreTag: String? = nil,
            highlightPostTag: String? = nil,
            snippetEllipsisText: String? = nil,
            restrictHighlightAndSnippetArrays: Bool? = nil,
            minWordSizefor1Typo: Int64? = nil,
            minWordSizefor2Typos: Int64? = nil,
            typoTolerance: Algolia.TypoTolerance? = nil,
            allowTyposOnNumericTokens: Bool? = nil,
            disableTypoToleranceOnAttributes: [String]? = nil,
            ignorePlurals: Algolia.IgnorePlurals? = nil,
            removeStopWords: Algolia.RemoveStopWords? = nil,
            queryLanguages: [Algolia.RecommendSearchParams.QueryLanguages]? = nil,
            decompoundQuery: Bool? = nil,
            enablePersonalization: Bool? = nil,
            queryType: Algolia.RecommendSearchParams.QueryType? = nil,
            removeWordsIfNoResults: Algolia.RecommendSearchParams.RemoveWordsIfNoResults? = nil,
            advancedSyntax: Bool? = nil,
            optionalWords: Algolia.OptionalWords? = nil,
            disableExactOnAttributes: [String]? = nil,
            exactOnSingleWordQuery: Algolia.RecommendSearchParams.ExactOnSingleWordQuery? = nil,
            alternativesAsExact: [Algolia.RecommendSearchParams.AlternativesAsExact]? = nil,
            advancedSyntaxFeatures: [Algolia.RecommendSearchParams.AdvancedSyntaxFeatures]? = nil,
            distinct: Algolia.Distinct? = nil,
            replaceSynonymsInHighlight: Bool? = nil,
            minProximity: Int64? = nil,
            responseFields: [String]? = nil,
            maxValuesPerFacet: Int64? = nil,
            sortFacetValuesBy: String? = nil,
            attributeCriteriaComputedByMinProximity: Bool? = nil,
            renderingContent: Algolia.RecommendRenderingContent? = nil,
            enableReRanking: Bool? = nil,
            reRankingApplyFilter: Algolia.ReRankingApplyFilter? = nil,
            enableRules: Bool? = nil
        ) {
            self.similarQuery = similarQuery
            self.filters = filters
            self.optionalFilters = optionalFilters
            self.numericFilters = numericFilters
            self.tagFilters = tagFilters
            self.sumOrFiltersScores = sumOrFiltersScores
            self.restrictSearchableAttributes = restrictSearchableAttributes
            self.facets = facets
            self.facetingAfterDistinct = facetingAfterDistinct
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
            self.query = query
            self.attributesForFaceting = attributesForFaceting
            self.replicas = replicas
            self.paginationLimitedTo = paginationLimitedTo
            self.unretrievableAttributes = unretrievableAttributes
            self.disableTypoToleranceOnWords = disableTypoToleranceOnWords
            self.attributesToTransliterate = attributesToTransliterate
            self.camelCaseAttributes = camelCaseAttributes
            self.decompoundedAttributes = decompoundedAttributes
            self.indexLanguages = indexLanguages
            self.disablePrefixOnAttributes = disablePrefixOnAttributes
            self.allowCompressionOfIntegerArray = allowCompressionOfIntegerArray
            self.numericAttributesForFiltering = numericAttributesForFiltering
            self.separatorsToIndex = separatorsToIndex
            self.searchableAttributes = searchableAttributes
            self.userData = userData
            self.customNormalization = customNormalization
            self.attributeForDistinct = attributeForDistinct
            self.maxFacetHits = maxFacetHits
            self.keepDiacriticsOnCharacters = keepDiacriticsOnCharacters
            self.customRanking = customRanking
            self.attributesToRetrieve = attributesToRetrieve
            self.relevancyStrictness = relevancyStrictness
            self.attributesToHighlight = attributesToHighlight
            self.attributesToSnippet = attributesToSnippet
            self.highlightPreTag = highlightPreTag
            self.highlightPostTag = highlightPostTag
            self.snippetEllipsisText = snippetEllipsisText
            self.restrictHighlightAndSnippetArrays = restrictHighlightAndSnippetArrays
            self.minWordSizefor1Typo = minWordSizefor1Typo
            self.minWordSizefor2Typos = minWordSizefor2Typos
            self.typoTolerance = typoTolerance
            self.allowTyposOnNumericTokens = allowTyposOnNumericTokens
            self.disableTypoToleranceOnAttributes = disableTypoToleranceOnAttributes
            self.ignorePlurals = ignorePlurals
            self.removeStopWords = removeStopWords
            self.queryLanguages = queryLanguages
            self.decompoundQuery = decompoundQuery
            self.enablePersonalization = enablePersonalization
            self.queryType = queryType
            self.removeWordsIfNoResults = removeWordsIfNoResults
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
            self.renderingContent = renderingContent
            self.enableReRanking = enableReRanking
            self.reRankingApplyFilter = reRankingApplyFilter
            self.enableRules = enableRules
        }
    }
}

extension Algolia.RecommendSearchParams.NaturalLanguages {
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

extension Algolia.RecommendSearchParams.IndexLanguages {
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

extension Algolia.RecommendSearchParams.QueryLanguages {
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

extension Algolia.RecommendSearchParams.QueryType {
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

extension Algolia.RecommendSearchParams.RemoveWordsIfNoResults {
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

extension Algolia.RecommendSearchParams.ExactOnSingleWordQuery {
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

extension Algolia.RecommendSearchParams.AlternativesAsExact {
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

extension Algolia.RecommendSearchParams.AdvancedSyntaxFeatures {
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

extension Algolia.RecommendSearchParams {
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

extension Algolia.RecommendSearchParams {
    public enum IndexLanguages: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Algolia.RecommendSearchParams {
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

extension Algolia.RecommendSearchParams {
    public enum QueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefixLast
        case prefixAll
        case prefixNone
        case other(String)
    }
}

extension Algolia.RecommendSearchParams {
    public enum RemoveWordsIfNoResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lastWords
        case firstWords
        case allOptional
        case other(String)
    }
}

extension Algolia.RecommendSearchParams {
    public enum ExactOnSingleWordQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attribute
        case none
        case word
        case other(String)
    }
}

extension Algolia.RecommendSearchParams {
    public enum AlternativesAsExact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignorePlurals
        case singleWordSynonym
        case multiWordsSynonym
        case ignoreConjugations
        case other(String)
    }
}

extension Algolia.RecommendSearchParams {
    public enum AdvancedSyntaxFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exactPhrase
        case excludeWords
        case other(String)
    }
}
