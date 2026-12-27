import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Creation: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        public var source: Algolia.Suggested.Actions.Creation.Source?

        public init(createdBy: String? = nil, source: Algolia.Suggested.Actions.Creation.Source? = nil) {
            self.createdBy = createdBy
            self.source = source
        }
    }
}

extension Algolia.Suggested.Actions.Creation.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SOURCE_UNSPECIFIED": .sourceUnspecified
            case "AUTOPILOT": .autopilot
            case "ASSIST": .assist
            case "DASHBOARD": .dashboard
            case "OBSERVER": .observer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sourceUnspecified: "SOURCE_UNSPECIFIED"
        case .autopilot: "AUTOPILOT"
        case .assist: "ASSIST"
        case .dashboard: "DASHBOARD"
        case .observer: "OBSERVER"
        case .other(let value): value
        }
    }
}

extension Algolia.Suggested.Actions.Creation {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceUnspecified
        case autopilot
        case assist
        case dashboard
        case observer
        case other(String)
    }
}
