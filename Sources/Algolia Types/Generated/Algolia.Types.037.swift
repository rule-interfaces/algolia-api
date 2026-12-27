import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DictionaryEntry: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var language: Algolia.DictionaryEntry.Language?
        public var word: String?
        public var words: [String]?
        public var decomposition: [String]?
        public var state: Algolia.DictionaryEntry.State?
        public var type: Algolia.DictionaryEntry.TypeValue?
        @Rest
        public var additional: [String: JSON]

        public init(
            objectId: String,
            language: Algolia.DictionaryEntry.Language? = nil,
            word: String? = nil,
            words: [String]? = nil,
            decomposition: [String]? = nil,
            state: Algolia.DictionaryEntry.State? = nil,
            type: Algolia.DictionaryEntry.TypeValue? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.objectId = objectId
            self.language = language
            self.word = word
            self.words = words
            self.decomposition = decomposition
            self.state = state
            self.type = type
            self.additional = additional
        }
    }
}

extension Algolia.DictionaryEntry.Language {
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

extension Algolia.DictionaryEntry.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Algolia.DictionaryEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension Algolia.DictionaryEntry {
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

extension Algolia.DictionaryEntry {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Algolia.DictionaryEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case standard
        case other(String)
    }
}
