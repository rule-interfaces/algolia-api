public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Algolia.Suggested.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Completion: Hashable, Sendable, JSON.Coded {
        @Named("completedBy")
        public var completedBy: String?
        public var source: Algolia.Suggested.Actions.Completion.Source?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(completedBy: String? = nil, source: Algolia.Suggested.Actions.Completion.Source? = nil, completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.completedBy = completedBy
            self.source = source
            self.completedAt = completedAt
        }
    }
}

extension Algolia.Suggested.Actions.Completion.Source {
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

extension Algolia.Suggested.Actions.Completion {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sourceUnspecified
        case autopilot
        case assist
        case dashboard
        case observer
        case other(String)
    }
}
