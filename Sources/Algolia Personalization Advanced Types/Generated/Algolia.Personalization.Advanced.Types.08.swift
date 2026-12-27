public import JSON
public import JSON_Macros

extension Algolia.Personalization.Advanced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var type: Algolia.Personalization.Advanced.Event.TypeValue
        public var name: String
        public var subtype: Algolia.Personalization.Advanced.Event.Subtype?

        public init(type: Algolia.Personalization.Advanced.Event.TypeValue, name: String, subtype: Algolia.Personalization.Advanced.Event.Subtype? = nil) {
            self.type = type
            self.name = name
            self.subtype = subtype
        }
    }
}

extension Algolia.Personalization.Advanced.Event.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "view": .view
            case "click": .click
            case "conversion": .conversion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .view: "view"
        case .click: "click"
        case .conversion: "conversion"
        case .other(let value): value
        }
    }
}

extension Algolia.Personalization.Advanced.Event.Subtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addToCart": .addToCart
            case "purchase": .purchase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addToCart: "addToCart"
        case .purchase: "purchase"
        case .other(let value): value
        }
    }
}

extension Algolia.Personalization.Advanced.Event {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case view
        case click
        case conversion
        case other(String)
    }
}

extension Algolia.Personalization.Advanced.Event {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToCart
        case purchase
        case other(String)
    }
}
