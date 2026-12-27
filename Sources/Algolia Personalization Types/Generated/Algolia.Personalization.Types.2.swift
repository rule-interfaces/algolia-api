import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Personalization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsScoring: Hashable, Sendable, JSON.Coded {
        public var score: Int64
        @Named("eventName")
        public var eventName: String
        @Named("eventType")
        public var eventType: Algolia.Personalization.EventsScoring.EventType

        public init(score: Int64, eventName: String, eventType: Algolia.Personalization.EventsScoring.EventType) {
            self.score = score
            self.eventName = eventName
            self.eventType = eventType
        }
    }
}

extension Algolia.Personalization.EventsScoring.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "click": .click
            case "conversion": .conversion
            case "view": .view
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .click: "click"
        case .conversion: "conversion"
        case .view: "view"
        case .other(let value): value
        }
    }
}

extension Algolia.Personalization.EventsScoring {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case click
        case conversion
        case view
        case other(String)
    }
}
