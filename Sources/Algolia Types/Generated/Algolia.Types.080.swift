import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HighlightResultOption: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("matchLevel")
        public var matchLevel: Algolia.HighlightResultOption.MatchLevel
        @Named("matchedWords")
        public var matchedWords: [String]
        @Named("fullyHighlighted")
        public var fullyHighlighted: Bool?

        public init(value: String, matchLevel: Algolia.HighlightResultOption.MatchLevel, matchedWords: [String], fullyHighlighted: Bool? = nil) {
            self.value = value
            self.matchLevel = matchLevel
            self.matchedWords = matchedWords
            self.fullyHighlighted = fullyHighlighted
        }
    }
}

extension Algolia.HighlightResultOption.MatchLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "partial": .partial
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .partial: "partial"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Algolia.HighlightResultOption {
    public enum MatchLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case partial
        case full
        case other(String)
    }
}
