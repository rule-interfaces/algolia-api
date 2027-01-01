import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MainInjectionQueryParameters: Hashable, Sendable, JSON.Coded {
        @Named("advancedSyntax")
        public var advancedSyntax: Bool?
        @Named("advancedSyntaxFeatures")
        public var advancedSyntaxFeatures: [Algolia.MainInjectionQueryParameters.AdvancedSyntaxFeatures]?
        @Named("allowTyposOnNumericTokens")
        public var allowTyposOnNumericTokens: Bool?
        @Named("alternativesAsExact")
        public var alternativesAsExact: [Algolia.MainInjectionQueryParameters.AlternativesAsExact]?
        @Named("attributeCriteriaComputedByMinProximity")
        public var attributeCriteriaComputedByMinProximity: Bool?
        @Named("attributesToHighlight")
        public var attributesToHighlight: [String]?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?
        @Named("attributesToSnippet")
        public var attributesToSnippet: [String]?
        @Named("clickAnalytics")
        public var clickAnalytics: Bool?
        @Named("disableExactOnAttributes")
        public var disableExactOnAttributes: [String]?
        @Named("disableTypoToleranceOnAttributes")
        public var disableTypoToleranceOnAttributes: [String]?
        public var distinct: Algolia.Distinct?
        @Named("enableABTest")
        public var enableAbTest: Bool?
        @Named("enablePersonalization")
        public var enablePersonalization: Bool?
        @Named("enableReRanking")
        public var enableReRanking: Bool?
        @Named("enableRules")
        public var enableRules: Bool?
        @Named("exactOnSingleWordQuery")
        public var exactOnSingleWordQuery: Algolia.MainInjectionQueryParameters.ExactOnSingleWordQuery?
        @Named("facetFilters")
        public var facetFilters: Algolia.FacetFilters?
        public var filters: String?
        @Named("getRankingInfo")
        public var getRankingInfo: Bool?
        @Named("highlightPostTag")
        public var highlightPostTag: String?
        @Named("highlightPreTag")
        public var highlightPreTag: String?
        @Named("ignorePlurals")
        public var ignorePlurals: Algolia.IgnorePlurals?
        @Named("minProximity")
        public var minProximity: Int64?
        @Named("minWordSizefor1Typo")
        public var minWordSizefor1Typo: Int64?
        @Named("minWordSizefor2Typos")
        public var minWordSizefor2Typos: Int64?
        @Named("naturalLanguages")
        public var naturalLanguages: [Algolia.MainInjectionQueryParameters.NaturalLanguages]?
        @Named("numericFilters")
        public var numericFilters: Algolia.NumericFilters?
        @Named("optionalFilters")
        public var optionalFilters: Algolia.OptionalFilters?
        @Named("optionalWords")
        public var optionalWords: Algolia.OptionalWords?
        @Named("percentileComputation")
        public var percentileComputation: Bool?
        @Named("personalizationImpact")
        public var personalizationImpact: Int64?
        @Named("queryLanguages")
        public var queryLanguages: [Algolia.MainInjectionQueryParameters.QueryLanguages]?
        @Named("queryType")
        public var queryType: Algolia.MainInjectionQueryParameters.QueryType?
        @Named("removeStopWords")
        public var removeStopWords: Algolia.RemoveStopWords?
        @Named("removeWordsIfNoResults")
        public var removeWordsIfNoResults: Algolia.MainInjectionQueryParameters.RemoveWordsIfNoResults?
        @Named("replaceSynonymsInHighlight")
        public var replaceSynonymsInHighlight: Bool?
        @Named("responseFields")
        public var responseFields: [String]?
        @Named("restrictHighlightAndSnippetArrays")
        public var restrictHighlightAndSnippetArrays: Bool?
        @Named("restrictSearchableAttributes")
        public var restrictSearchableAttributes: [String]?
        @Named("ruleContexts")
        public var ruleContexts: [String]?
        @Named("snippetEllipsisText")
        public var snippetEllipsisText: String?
        public var synonyms: Bool?
        @Named("typoTolerance")
        public var typoTolerance: Algolia.TypoTolerance?
        @Named("facetingAfterDistinct")
        public var facetingAfterDistinct: Bool?
        public var facets: [String]?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        @Named("maxValuesPerFacet")
        public var maxValuesPerFacet: Int64?
        @Named("renderingContent")
        public var renderingContent: Algolia.CompositionRenderingContent?
        @Named("sortFacetValuesBy")
        public var sortFacetValuesBy: String?
        @Named("sumOrFiltersScores")
        public var sumOrFiltersScores: Bool?

        @inline(never)
        public init(
            advancedSyntax: Bool? = nil,
            advancedSyntaxFeatures: [Algolia.MainInjectionQueryParameters.AdvancedSyntaxFeatures]? = nil,
            allowTyposOnNumericTokens: Bool? = nil,
            alternativesAsExact: [Algolia.MainInjectionQueryParameters.AlternativesAsExact]? = nil,
            attributeCriteriaComputedByMinProximity: Bool? = nil,
            attributesToHighlight: [String]? = nil,
            attributesToRetrieve: [String]? = nil,
            attributesToSnippet: [String]? = nil,
            clickAnalytics: Bool? = nil,
            disableExactOnAttributes: [String]? = nil,
            disableTypoToleranceOnAttributes: [String]? = nil,
            distinct: Algolia.Distinct? = nil,
            enableAbTest: Bool? = nil,
            enablePersonalization: Bool? = nil,
            enableReRanking: Bool? = nil,
            enableRules: Bool? = nil,
            exactOnSingleWordQuery: Algolia.MainInjectionQueryParameters.ExactOnSingleWordQuery? = nil,
            facetFilters: Algolia.FacetFilters? = nil,
            filters: String? = nil,
            getRankingInfo: Bool? = nil,
            highlightPostTag: String? = nil,
            highlightPreTag: String? = nil,
            ignorePlurals: Algolia.IgnorePlurals? = nil,
            minProximity: Int64? = nil,
            minWordSizefor1Typo: Int64? = nil,
            minWordSizefor2Typos: Int64? = nil,
            naturalLanguages: [Algolia.MainInjectionQueryParameters.NaturalLanguages]? = nil,
            numericFilters: Algolia.NumericFilters? = nil,
            optionalFilters: Algolia.OptionalFilters? = nil,
            optionalWords: Algolia.OptionalWords? = nil,
            percentileComputation: Bool? = nil,
            personalizationImpact: Int64? = nil,
            queryLanguages: [Algolia.MainInjectionQueryParameters.QueryLanguages]? = nil,
            queryType: Algolia.MainInjectionQueryParameters.QueryType? = nil,
            removeStopWords: Algolia.RemoveStopWords? = nil,
            removeWordsIfNoResults: Algolia.MainInjectionQueryParameters.RemoveWordsIfNoResults? = nil,
            replaceSynonymsInHighlight: Bool? = nil,
            responseFields: [String]? = nil,
            restrictHighlightAndSnippetArrays: Bool? = nil,
            restrictSearchableAttributes: [String]? = nil,
            ruleContexts: [String]? = nil,
            snippetEllipsisText: String? = nil,
            synonyms: Bool? = nil,
            typoTolerance: Algolia.TypoTolerance? = nil,
            facetingAfterDistinct: Bool? = nil,
            facets: [String]? = nil,
            hitsPerPage: Int64? = nil,
            maxValuesPerFacet: Int64? = nil,
            renderingContent: Algolia.CompositionRenderingContent? = nil,
            sortFacetValuesBy: String? = nil,
            sumOrFiltersScores: Bool? = nil
        ) {
            self.advancedSyntax = advancedSyntax
            self.advancedSyntaxFeatures = advancedSyntaxFeatures
            self.allowTyposOnNumericTokens = allowTyposOnNumericTokens
            self.alternativesAsExact = alternativesAsExact
            self.attributeCriteriaComputedByMinProximity = attributeCriteriaComputedByMinProximity
            self.attributesToHighlight = attributesToHighlight
            self.attributesToRetrieve = attributesToRetrieve
            self.attributesToSnippet = attributesToSnippet
            self.clickAnalytics = clickAnalytics
            self.disableExactOnAttributes = disableExactOnAttributes
            self.disableTypoToleranceOnAttributes = disableTypoToleranceOnAttributes
            self.distinct = distinct
            self.enableAbTest = enableAbTest
            self.enablePersonalization = enablePersonalization
            self.enableReRanking = enableReRanking
            self.enableRules = enableRules
            self.exactOnSingleWordQuery = exactOnSingleWordQuery
            self.facetFilters = facetFilters
            self.filters = filters
            self.getRankingInfo = getRankingInfo
            self.highlightPostTag = highlightPostTag
            self.highlightPreTag = highlightPreTag
            self.ignorePlurals = ignorePlurals
            self.minProximity = minProximity
            self.minWordSizefor1Typo = minWordSizefor1Typo
            self.minWordSizefor2Typos = minWordSizefor2Typos
            self.naturalLanguages = naturalLanguages
            self.numericFilters = numericFilters
            self.optionalFilters = optionalFilters
            self.optionalWords = optionalWords
            self.percentileComputation = percentileComputation
            self.personalizationImpact = personalizationImpact
            self.queryLanguages = queryLanguages
            self.queryType = queryType
            self.removeStopWords = removeStopWords
            self.removeWordsIfNoResults = removeWordsIfNoResults
            self.replaceSynonymsInHighlight = replaceSynonymsInHighlight
            self.responseFields = responseFields
            self.restrictHighlightAndSnippetArrays = restrictHighlightAndSnippetArrays
            self.restrictSearchableAttributes = restrictSearchableAttributes
            self.ruleContexts = ruleContexts
            self.snippetEllipsisText = snippetEllipsisText
            self.synonyms = synonyms
            self.typoTolerance = typoTolerance
            self.facetingAfterDistinct = facetingAfterDistinct
            self.facets = facets
            self.hitsPerPage = hitsPerPage
            self.maxValuesPerFacet = maxValuesPerFacet
            self.renderingContent = renderingContent
            self.sortFacetValuesBy = sortFacetValuesBy
            self.sumOrFiltersScores = sumOrFiltersScores
        }
    }
}

extension Algolia.MainInjectionQueryParameters.AdvancedSyntaxFeatures {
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

extension Algolia.MainInjectionQueryParameters.AlternativesAsExact {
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

extension Algolia.MainInjectionQueryParameters.ExactOnSingleWordQuery {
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

extension Algolia.MainInjectionQueryParameters.NaturalLanguages {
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

extension Algolia.MainInjectionQueryParameters.QueryLanguages {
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

extension Algolia.MainInjectionQueryParameters.QueryType {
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

extension Algolia.MainInjectionQueryParameters.RemoveWordsIfNoResults {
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

extension Algolia.MainInjectionQueryParameters {
    public enum AdvancedSyntaxFeatures: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exactPhrase
        case excludeWords
        case other(String)
    }
}

extension Algolia.MainInjectionQueryParameters {
    public enum AlternativesAsExact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignorePlurals
        case singleWordSynonym
        case multiWordsSynonym
        case ignoreConjugations
        case other(String)
    }
}

extension Algolia.MainInjectionQueryParameters {
    public enum ExactOnSingleWordQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attribute
        case none
        case word
        case other(String)
    }
}

extension Algolia.MainInjectionQueryParameters {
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

extension Algolia.MainInjectionQueryParameters {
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

extension Algolia.MainInjectionQueryParameters {
    public enum QueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefixLast
        case prefixAll
        case prefixNone
        case other(String)
    }
}

extension Algolia.MainInjectionQueryParameters {
    public enum RemoveWordsIfNoResults: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case lastWords
        case firstWords
        case allOptional
        case other(String)
    }
}
