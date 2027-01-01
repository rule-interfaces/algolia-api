import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchParameters: Hashable, Sendable, JSON.Coded {
        @Named("queryType")
        public var queryType: Algolia.Agent.Studio.SearchParameters.QueryType?
        @Named("similarQuery")
        public var similarQuery: String?
        @Named("queryLanguages")
        public var queryLanguages: [Algolia.Agent.Studio.SearchParameters.QueryLanguages]?
        @Named("advancedSyntax")
        public var advancedSyntax: Bool?
        @Named("advancedSyntaxFeatures")
        public var advancedSyntaxFeatures: [Algolia.Agent.Studio.SearchParameters.AdvancedSyntaxFeatures]?
        @Named("alternativesAsExact")
        public var alternativesAsExact: [Algolia.Agent.Studio.SearchParameters.AlternativesAsExact]?
        @Named("decompoundQuery")
        public var decompoundQuery: Bool?
        @Named("typoTolerance")
        public var typoTolerance: Algolia.Agent.Studio.TypoToleranceUnion?
        @Named("allowTyposOnNumericTokens")
        public var allowTyposOnNumericTokens: Bool?
        @Named("minWordSizeFor1Typo")
        public var minWordSizeFor1Typo: Int64?
        @Named("minWordSizeFor2Typos")
        public var minWordSizeFor2Typos: Int64?
        @Named("disableTypoToleranceOnAttributes")
        public var disableTypoToleranceOnAttributes: [String]?
        public var filters: String?
        @Named("facetFilters")
        public var facetFilters: Algolia.Agent.Studio.FacetFiltersUnion?
        public var facets: Algolia.Agent.Studio.FacetsUnion?
        @Named("maxValuesPerFacet")
        public var maxValuesPerFacet: Int64?
        @Named("maxFacetHits")
        public var maxFacetHits: Int64?
        @Named("facetingAfterDistinct")
        public var facetingAfterDistinct: Bool?
        @Named("sortFacetValuesBy")
        public var sortFacetValuesBy: String?
        @Named("numericFilters")
        public var numericFilters: Algolia.Agent.Studio.NumericFiltersUnion?
        @Named("tagFilters")
        public var tagFilters: Algolia.Agent.Studio.TagFiltersUnion?
        @Named("sumOrFiltersScores")
        public var sumOrFiltersScores: Bool?
        @Named("aroundLatLng")
        public var aroundLatLng: String?
        @Named("aroundLatLngViaIp")
        public var aroundLatLngViaIp: Bool?
        @Named("aroundRadius")
        public var aroundRadius: Algolia.Agent.Studio.AroundRadiusUnion?
        @Named("aroundPrecision")
        public var aroundPrecision: Algolia.Agent.Studio.AroundPrecisionUnion?
        @Named("minimumAroundRadius")
        public var minimumAroundRadius: Int64?
        @Named("insideBoundingBox")
        public var insideBoundingBox: Algolia.Agent.Studio.InsideBoundingBoxUnion?
        @Named("insidePolygon")
        public var insidePolygon: Algolia.Agent.Studio.InsidePolygonUnion?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?
        @Named("attributesToSnippet")
        public var attributesToSnippet: [String]?
        @Named("snippetEllipsisText")
        public var snippetEllipsisText: String?
        @Named("restrictHighlightAndSnippetArrays")
        public var restrictHighlightAndSnippetArrays: Bool?
        public var page: Int64?
        public var offset: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        public var length: Int64?
        @Named("getRankingInfo")
        public var getRankingInfo: Bool?
        @Named("relevancyStrictness")
        public var relevancyStrictness: Int64?
        @Named("minProximity")
        public var minProximity: Int64?
        @Named("attributeCriteriaComputedByMinProximity")
        public var attributeCriteriaComputedByMinProximity: Bool?
        public var distinct: Algolia.Agent.Studio.DistinctUnion?
        @Named("enableRules")
        public var enableRules: Bool?
        @Named("enablePersonalization")
        public var enablePersonalization: Bool?
        @Named("personalizationImpact")
        public var personalizationImpact: Int64?
        @Named("enableAbTest")
        public var enableAbTest: Bool?
        @Named("enableReRanking")
        public var enableReRanking: Bool?
        @Named("reRankingApplyFilter")
        public var reRankingApplyFilter: Algolia.Agent.Studio.ReRankingApplyFilterUnion?
        @Named("ruleContexts")
        public var ruleContexts: [String]?
        @Named("removeStopWords")
        public var removeStopWords: Algolia.Agent.Studio.RemoveStopWordsUnion?
        @Named("ignorePlurals")
        public var ignorePlurals: Algolia.Agent.Studio.IgnorePluralsUnion?
        @Named("removeWordsIfNoResults")
        public var removeWordsIfNoResults: Algolia.Agent.Studio.SearchParameters.RemoveWordsIfNoResults?
        @Named("optionalWords")
        public var optionalWords: Algolia.Agent.Studio.OptionalWordsUnion?
        @Named("optionalFilters")
        public var optionalFilters: Algolia.Agent.Studio.OptionalFiltersUnion?
        public var synonyms: Bool?
        @Named("replaceSynonymsInHighlight")
        public var replaceSynonymsInHighlight: Bool?
        public var analytics: Bool?
        @Named("analyticsTags")
        public var analyticsTags: [String]?
        @Named("clickAnalytics")
        public var clickAnalytics: Bool?
        @Named("userToken")
        public var userToken: String?
        @Named("restrictSearchableAttributes")
        public var restrictSearchableAttributes: [String]?
        @Named("disableExactOnAttributes")
        public var disableExactOnAttributes: [String]?
        @Named("exactOnSingleWordQuery")
        public var exactOnSingleWordQuery: Algolia.Agent.Studio.SearchParameters.ExactOnSingleWordQuery?
        @Named("naturalLanguages")
        public var naturalLanguages: [Algolia.Agent.Studio.SearchParameters.NaturalLanguages]?
        @Named("percentileComputation")
        public var percentileComputation: Bool?
        public var explain: [String]?

        @inline(never)
        public init(
            queryType: Algolia.Agent.Studio.SearchParameters.QueryType? = nil,
            similarQuery: String? = nil,
            queryLanguages: [Algolia.Agent.Studio.SearchParameters.QueryLanguages]? = nil,
            advancedSyntax: Bool? = nil,
            advancedSyntaxFeatures: [Algolia.Agent.Studio.SearchParameters.AdvancedSyntaxFeatures]? = nil,
            alternativesAsExact: [Algolia.Agent.Studio.SearchParameters.AlternativesAsExact]? = nil,
            decompoundQuery: Bool? = nil,
            typoTolerance: Algolia.Agent.Studio.TypoToleranceUnion? = nil,
            allowTyposOnNumericTokens: Bool? = nil,
            minWordSizeFor1Typo: Int64? = nil,
            minWordSizeFor2Typos: Int64? = nil,
            disableTypoToleranceOnAttributes: [String]? = nil,
            filters: String? = nil,
            facetFilters: Algolia.Agent.Studio.FacetFiltersUnion? = nil,
            facets: Algolia.Agent.Studio.FacetsUnion? = nil,
            maxValuesPerFacet: Int64? = nil,
            maxFacetHits: Int64? = nil,
            facetingAfterDistinct: Bool? = nil,
            sortFacetValuesBy: String? = nil,
            numericFilters: Algolia.Agent.Studio.NumericFiltersUnion? = nil,
            tagFilters: Algolia.Agent.Studio.TagFiltersUnion? = nil,
            sumOrFiltersScores: Bool? = nil,
            aroundLatLng: String? = nil,
            aroundLatLngViaIp: Bool? = nil,
            aroundRadius: Algolia.Agent.Studio.AroundRadiusUnion? = nil,
            aroundPrecision: Algolia.Agent.Studio.AroundPrecisionUnion? = nil,
            minimumAroundRadius: Int64? = nil,
            insideBoundingBox: Algolia.Agent.Studio.InsideBoundingBoxUnion? = nil,
            insidePolygon: Algolia.Agent.Studio.InsidePolygonUnion? = nil,
            attributesToRetrieve: [String]? = nil,
            attributesToSnippet: [String]? = nil,
            snippetEllipsisText: String? = nil,
            restrictHighlightAndSnippetArrays: Bool? = nil,
            page: Int64? = nil,
            offset: Int64? = nil,
            hitsPerPage: Int64? = nil,
            length: Int64? = nil,
            getRankingInfo: Bool? = nil,
            relevancyStrictness: Int64? = nil,
            minProximity: Int64? = nil,
            attributeCriteriaComputedByMinProximity: Bool? = nil,
            distinct: Algolia.Agent.Studio.DistinctUnion? = nil,
            enableRules: Bool? = nil,
            enablePersonalization: Bool? = nil,
            personalizationImpact: Int64? = nil,
            enableAbTest: Bool? = nil,
            enableReRanking: Bool? = nil,
            reRankingApplyFilter: Algolia.Agent.Studio.ReRankingApplyFilterUnion? = nil,
            ruleContexts: [String]? = nil,
            removeStopWords: Algolia.Agent.Studio.RemoveStopWordsUnion? = nil,
            ignorePlurals: Algolia.Agent.Studio.IgnorePluralsUnion? = nil,
            removeWordsIfNoResults: Algolia.Agent.Studio.SearchParameters.RemoveWordsIfNoResults? = nil,
            optionalWords: Algolia.Agent.Studio.OptionalWordsUnion? = nil,
            optionalFilters: Algolia.Agent.Studio.OptionalFiltersUnion? = nil,
            synonyms: Bool? = nil,
            replaceSynonymsInHighlight: Bool? = nil,
            analytics: Bool? = nil,
            analyticsTags: [String]? = nil,
            clickAnalytics: Bool? = nil,
            userToken: String? = nil,
            restrictSearchableAttributes: [String]? = nil,
            disableExactOnAttributes: [String]? = nil,
            exactOnSingleWordQuery: Algolia.Agent.Studio.SearchParameters.ExactOnSingleWordQuery? = nil,
            naturalLanguages: [Algolia.Agent.Studio.SearchParameters.NaturalLanguages]? = nil,
            percentileComputation: Bool? = nil,
            explain: [String]? = nil
        ) {
            self.queryType = queryType
            self.similarQuery = similarQuery
            self.queryLanguages = queryLanguages
            self.advancedSyntax = advancedSyntax
            self.advancedSyntaxFeatures = advancedSyntaxFeatures
            self.alternativesAsExact = alternativesAsExact
            self.decompoundQuery = decompoundQuery
            self.typoTolerance = typoTolerance
            self.allowTyposOnNumericTokens = allowTyposOnNumericTokens
            self.minWordSizeFor1Typo = minWordSizeFor1Typo
            self.minWordSizeFor2Typos = minWordSizeFor2Typos
            self.disableTypoToleranceOnAttributes = disableTypoToleranceOnAttributes
            self.filters = filters
            self.facetFilters = facetFilters
            self.facets = facets
            self.maxValuesPerFacet = maxValuesPerFacet
            self.maxFacetHits = maxFacetHits
            self.facetingAfterDistinct = facetingAfterDistinct
            self.sortFacetValuesBy = sortFacetValuesBy
            self.numericFilters = numericFilters
            self.tagFilters = tagFilters
            self.sumOrFiltersScores = sumOrFiltersScores
            self.aroundLatLng = aroundLatLng
            self.aroundLatLngViaIp = aroundLatLngViaIp
            self.aroundRadius = aroundRadius
            self.aroundPrecision = aroundPrecision
            self.minimumAroundRadius = minimumAroundRadius
            self.insideBoundingBox = insideBoundingBox
            self.insidePolygon = insidePolygon
            self.attributesToRetrieve = attributesToRetrieve
            self.attributesToSnippet = attributesToSnippet
            self.snippetEllipsisText = snippetEllipsisText
            self.restrictHighlightAndSnippetArrays = restrictHighlightAndSnippetArrays
            self.page = page
            self.offset = offset
            self.hitsPerPage = hitsPerPage
            self.length = length
            self.getRankingInfo = getRankingInfo
            self.relevancyStrictness = relevancyStrictness
            self.minProximity = minProximity
            self.attributeCriteriaComputedByMinProximity = attributeCriteriaComputedByMinProximity
            self.distinct = distinct
            self.enableRules = enableRules
            self.enablePersonalization = enablePersonalization
            self.personalizationImpact = personalizationImpact
            self.enableAbTest = enableAbTest
            self.enableReRanking = enableReRanking
            self.reRankingApplyFilter = reRankingApplyFilter
            self.ruleContexts = ruleContexts
            self.removeStopWords = removeStopWords
            self.ignorePlurals = ignorePlurals
            self.removeWordsIfNoResults = removeWordsIfNoResults
            self.optionalWords = optionalWords
            self.optionalFilters = optionalFilters
            self.synonyms = synonyms
            self.replaceSynonymsInHighlight = replaceSynonymsInHighlight
            self.analytics = analytics
            self.analyticsTags = analyticsTags
            self.clickAnalytics = clickAnalytics
            self.userToken = userToken
            self.restrictSearchableAttributes = restrictSearchableAttributes
            self.disableExactOnAttributes = disableExactOnAttributes
            self.exactOnSingleWordQuery = exactOnSingleWordQuery
            self.naturalLanguages = naturalLanguages
            self.percentileComputation = percentileComputation
            self.explain = explain
        }
    }
}

extension Algolia.Agent.Studio.SearchParameters.QueryType {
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

extension Algolia.Agent.Studio.SearchParameters.QueryLanguages {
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

extension Algolia.Agent.Studio.SearchParameters.AdvancedSyntaxFeatures {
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

extension Algolia.Agent.Studio.SearchParameters.AlternativesAsExact {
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

extension Algolia.Agent.Studio.SearchParameters.RemoveWordsIfNoResults {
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

extension Algolia.Agent.Studio.SearchParameters.ExactOnSingleWordQuery {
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

extension Algolia.Agent.Studio.SearchParameters.NaturalLanguages {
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

extension Algolia.Agent.Studio.SearchParameters {
    public enum QueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefixLast
        case prefixAll
        case prefixNone
        case other(String)
    }
}

extension Algolia.Agent.Studio.SearchParameters {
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

extension Algolia.Agent.Studio.SearchParameters {
    public enum AdvancedSyntaxFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exactPhrase
        case excludeWords
        case other(String)
    }
}

extension Algolia.Agent.Studio.SearchParameters {
    public enum AlternativesAsExact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignorePlurals
        case singleWordSynonym
        case multiWordsSynonym
        case ignoreConjugations
        case other(String)
    }
}

extension Algolia.Agent.Studio.SearchParameters {
    public enum RemoveWordsIfNoResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lastWords
        case firstWords
        case allOptional
        case other(String)
    }
}

extension Algolia.Agent.Studio.SearchParameters {
    public enum ExactOnSingleWordQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attribute
        case none
        case word
        case other(String)
    }
}

extension Algolia.Agent.Studio.SearchParameters {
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
