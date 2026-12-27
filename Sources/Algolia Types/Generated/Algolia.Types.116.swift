import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Injection: Hashable, Sendable, JSON.Coded {
        public var main: Algolia.InjectionMain
        @Named("injectedItems")
        public var injectedItems: [Algolia.InjectionInjectedItem]?
        public var deduplication: Algolia.Injection.Deduplication?

        public init(main: Algolia.InjectionMain, injectedItems: [Algolia.InjectionInjectedItem]? = nil, deduplication: Algolia.Injection.Deduplication? = nil) {
            self.main = main
            self.injectedItems = injectedItems
            self.deduplication = deduplication
        }
    }
}

extension Algolia.Injection.Deduplication.Positioning {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "highest": .highest
            case "highestInjected": .highestInjected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .highest: "highest"
        case .highestInjected: "highestInjected"
        case .other(let value): value
        }
    }
}

extension Algolia.Injection.Deduplication {
    public enum Positioning: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case highest
        case highestInjected
        case other(String)
    }
}

extension Algolia.Injection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deduplication: Hashable, Sendable, JSON.Coded {
        public var positioning: Algolia.Injection.Deduplication.Positioning

        public init(positioning: Algolia.Injection.Deduplication.Positioning) {
            self.positioning = positioning
        }
    }
}
