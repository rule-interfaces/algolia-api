public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricEvidence: Hashable, Sendable, JSON.Coded {
        public var status: Algolia.Analytics.MetricEvidence.Status

        public init(status: Algolia.Analytics.MetricEvidence.Status) {
            self.status = status
        }
    }
}

extension Algolia.Analytics.MetricEvidence.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enough": .enough
            case "not_enough": .notEnough
            case "collecting": .collecting
            case "no_data": .noData
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enough: "enough"
        case .notEnough: "not_enough"
        case .collecting: "collecting"
        case .noData: "no_data"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Algolia.Analytics.MetricEvidence {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enough
        case notEnough
        case collecting
        case noData
        case unavailable
        case other(String)
    }
}
