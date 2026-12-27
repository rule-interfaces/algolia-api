import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AguiResume: Hashable, Sendable, JSON.Coded {
        @Named("interruptId")
        public var interruptId: String
        public var status: Algolia.Agent.Studio.AguiResume.Status
        public var payload: JSON?

        public init(interruptId: String, status: Algolia.Agent.Studio.AguiResume.Status, payload: JSON? = nil) {
            self.interruptId = interruptId
            self.status = status
            self.payload = payload
        }
    }
}

extension Algolia.Agent.Studio.AguiResume.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "resolved": .resolved
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resolved: "resolved"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Algolia.Agent.Studio.AguiResume {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resolved
        case cancelled
        case other(String)
    }
}
