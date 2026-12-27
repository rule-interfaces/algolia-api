import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SynonymHit: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var type: Algolia.SynonymHit.TypeValue
        public var synonyms: [String]?
        public var input: String?
        public var word: String?
        public var corrections: [String]?
        public var placeholder: String?
        public var replacements: [String]?

        public init(
            objectId: String,
            type: Algolia.SynonymHit.TypeValue,
            synonyms: [String]? = nil,
            input: String? = nil,
            word: String? = nil,
            corrections: [String]? = nil,
            placeholder: String? = nil,
            replacements: [String]? = nil
        ) {
            self.objectId = objectId
            self.type = type
            self.synonyms = synonyms
            self.input = input
            self.word = word
            self.corrections = corrections
            self.placeholder = placeholder
            self.replacements = replacements
        }
    }
}

extension Algolia.SynonymHit.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "synonym": .synonym
            case "onewaysynonym": .onewaysynonym
            case "altcorrection1": .altcorrection1
            case "altcorrection2": .altcorrection2
            case "placeholder": .placeholder
            case "oneWaySynonym": .oneWaySynonym
            case "altCorrection1": .altCorrection1
            case "altCorrection2": .altCorrection2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .synonym: "synonym"
        case .onewaysynonym: "onewaysynonym"
        case .altcorrection1: "altcorrection1"
        case .altcorrection2: "altcorrection2"
        case .placeholder: "placeholder"
        case .oneWaySynonym: "oneWaySynonym"
        case .altCorrection1: "altCorrection1"
        case .altCorrection2: "altCorrection2"
        case .other(let value): value
        }
    }
}

extension Algolia.SynonymHit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case synonym
        case onewaysynonym
        case altcorrection1
        case altcorrection2
        case placeholder
        case oneWaySynonym
        case altCorrection1
        case altCorrection2
        case other(String)
    }
}
