public import Algolia_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dictionaries: Dictionaries.Interface, Sendable {
        public protocol Interface {
            var all: AlgoliaContracts.API.V1.Dictionaries.All { get }
            func batch(
                dictionaryName: String,
                _ request: AlgoliaContracts.API.V1.Dictionaries.Request.Batch
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Dictionaries.Reply.BatchHeaders, Algolia.UpdatedAtResponse>
            func search(
                dictionaryName: String,
                _ request: AlgoliaContracts.API.V1.Dictionaries.Request.Search
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Dictionaries.Reply.SearchHeaders, Algolia.SearchDictionaryEntriesResponse>
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Dictionaries.Batch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/dictionaries"
        \.dictionaryName
        "batch"
        HTTP.Body.json(AlgoliaContracts.API.V1.Dictionaries.Request.Batch.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Dictionaries.Reply.BatchHeaders>, HTTP.Reply.JSON<Algolia.UpdatedAtResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Dictionaries.Reply.BatchHeaders.self), HTTP.Reply.JSON(Algolia.UpdatedAtResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/dictionaries"
        \.dictionaryName
        "search"
        HTTP.Body.json(AlgoliaContracts.API.V1.Dictionaries.Request.Search.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Dictionaries.Reply.SearchHeaders>, HTTP.Reply.JSON<Algolia.SearchDictionaryEntriesResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Dictionaries.Reply.SearchHeaders.self), HTTP.Reply.JSON(Algolia.SearchDictionaryEntriesResponse.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Dictionaries {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Dictionaries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        public var requests: [AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests]
        @Named("clearExistingDictionaryEntries")
        public var clearExistingDictionaryEntries: Bool?

        public init(requests: [AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests], clearExistingDictionaryEntries: Bool? = nil) {
            self.requests = requests
            self.clearExistingDictionaryEntries = clearExistingDictionaryEntries
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        public var language: AlgoliaContracts.API.V1.Dictionaries.Request.Search.Language?

        public init(query: String, page: Int64? = nil, hitsPerPage: Int64? = nil, language: AlgoliaContracts.API.V1.Dictionaries.Request.Search.Language? = nil) {
            self.query = query
            self.page = page
            self.hitsPerPage = hitsPerPage
            self.language = language
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Dictionaries.Reply {
    public struct BatchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.Reply {
    public struct SearchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addEntry": .addEntry
            case "deleteEntry": .deleteEntry
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addEntry: "addEntry"
        case .deleteEntry: "deleteEntry"
        case .other(let value): value
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addEntry
        case deleteEntry
        case other(String)
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.Request.Batch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var action: AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests.Action
        public var body: Algolia.DictionaryEntry

        public init(action: AlgoliaContracts.API.V1.Dictionaries.Request.Batch.Requests.Action, body: Algolia.DictionaryEntry) {
            self.action = action
            self.body = body
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.Reply.BatchHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Dictionaries.Reply.BatchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Dictionaries.Request.Search.Language {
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

extension AlgoliaContracts.API.V1.Dictionaries.Request.Search {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension AlgoliaContracts.API.V1.Dictionaries.Reply.SearchHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Dictionaries.Reply.SearchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
