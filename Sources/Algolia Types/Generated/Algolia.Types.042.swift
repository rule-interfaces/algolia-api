import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionParams: Hashable, Sendable, JSON.Coded {
        public var analytics: Bool?
        @Named("analyticsTags")
        public var analyticsTags: [String]?
        @Named("aroundLatLng")
        public var aroundLatLng: String?
        @Named("aroundLatLngViaIP")
        public var aroundLatLngViaIp: Bool?
        @Named("aroundRadius")
        public var aroundRadius: Algolia.AroundRadius?
        @Named("aroundPrecision")
        public var aroundPrecision: Algolia.AroundPrecision?
        @Named("clickAnalytics")
        public var clickAnalytics: Bool?
        @Named("enableABTest")
        public var enableAbTest: Bool?
        @Named("enablePersonalization")
        public var enablePersonalization: Bool?
        @Named("enableReRanking")
        public var enableReRanking: Bool?
        @Named("enableRules")
        public var enableRules: Bool?
        @Named("facetFilters")
        public var facetFilters: Algolia.FacetFilters?
        public var facets: [String]?
        public var filters: String?
        @Named("getRankingInfo")
        public var getRankingInfo: Bool?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        @Named("injectedItems")
        public var injectedItems: [String: Algolia.ExternalInjectedItem]?
        @Named("insideBoundingBox")
        public var insideBoundingBox: Algolia.InsideBoundingBox?
        @Named("insidePolygon")
        public var insidePolygon: [[Double]]?
        @Named("minimumAroundRadius")
        public var minimumAroundRadius: Int64?
        @Named("naturalLanguages")
        public var naturalLanguages: [Algolia.CompositionParams.NaturalLanguages]?
        @Named("numericFilters")
        public var numericFilters: Algolia.NumericFilters?
        @Named("optionalFilters")
        public var optionalFilters: Algolia.OptionalFilters?
        public var page: Int64?
        public var query: String?
        @Named("queryLanguages")
        public var queryLanguages: [Algolia.CompositionParams.QueryLanguages]?
        @Named("relevancyStrictness")
        public var relevancyStrictness: Int64?
        @Named("ruleContexts")
        public var ruleContexts: [String]?
        @Named("sortBy")
        public var sortBy: String?
        @Named("userToken")
        public var userToken: String?

        public init(
            analytics: Bool? = nil,
            analyticsTags: [String]? = nil,
            aroundLatLng: String? = nil,
            aroundLatLngViaIp: Bool? = nil,
            aroundRadius: Algolia.AroundRadius? = nil,
            aroundPrecision: Algolia.AroundPrecision? = nil,
            clickAnalytics: Bool? = nil,
            enableAbTest: Bool? = nil,
            enablePersonalization: Bool? = nil,
            enableReRanking: Bool? = nil,
            enableRules: Bool? = nil,
            facetFilters: Algolia.FacetFilters? = nil,
            facets: [String]? = nil,
            filters: String? = nil,
            getRankingInfo: Bool? = nil,
            hitsPerPage: Int64? = nil,
            injectedItems: [String: Algolia.ExternalInjectedItem]? = nil,
            insideBoundingBox: Algolia.InsideBoundingBox? = nil,
            insidePolygon: [[Double]]? = nil,
            minimumAroundRadius: Int64? = nil,
            naturalLanguages: [Algolia.CompositionParams.NaturalLanguages]? = nil,
            numericFilters: Algolia.NumericFilters? = nil,
            optionalFilters: Algolia.OptionalFilters? = nil,
            page: Int64? = nil,
            query: String? = nil,
            queryLanguages: [Algolia.CompositionParams.QueryLanguages]? = nil,
            relevancyStrictness: Int64? = nil,
            ruleContexts: [String]? = nil,
            sortBy: String? = nil,
            userToken: String? = nil
        ) {
            self.analytics = analytics
            self.analyticsTags = analyticsTags
            self.aroundLatLng = aroundLatLng
            self.aroundLatLngViaIp = aroundLatLngViaIp
            self.aroundRadius = aroundRadius
            self.aroundPrecision = aroundPrecision
            self.clickAnalytics = clickAnalytics
            self.enableAbTest = enableAbTest
            self.enablePersonalization = enablePersonalization
            self.enableReRanking = enableReRanking
            self.enableRules = enableRules
            self.facetFilters = facetFilters
            self.facets = facets
            self.filters = filters
            self.getRankingInfo = getRankingInfo
            self.hitsPerPage = hitsPerPage
            self.injectedItems = injectedItems
            self.insideBoundingBox = insideBoundingBox
            self.insidePolygon = insidePolygon
            self.minimumAroundRadius = minimumAroundRadius
            self.naturalLanguages = naturalLanguages
            self.numericFilters = numericFilters
            self.optionalFilters = optionalFilters
            self.page = page
            self.query = query
            self.queryLanguages = queryLanguages
            self.relevancyStrictness = relevancyStrictness
            self.ruleContexts = ruleContexts
            self.sortBy = sortBy
            self.userToken = userToken
        }
    }
}

extension Algolia.CompositionParams.NaturalLanguages {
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

extension Algolia.CompositionParams.QueryLanguages {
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

extension Algolia.CompositionParams {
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

extension Algolia.CompositionParams {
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
