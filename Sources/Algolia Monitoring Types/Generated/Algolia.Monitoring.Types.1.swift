public import JSON
public import JSON_Macros

extension Algolia.Monitoring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Incident: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var status: Algolia.Monitoring.Incident.Status?

        public init(title: String? = nil, status: Algolia.Monitoring.Incident.Status? = nil) {
            self.title = title
            self.status = status
        }
    }
}

extension Algolia.Monitoring.Incident.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "operational": .operational
            case "degraded_performance": .degradedPerformance
            case "partial_outage": .partialOutage
            case "major_outage": .majorOutage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operational: "operational"
        case .degradedPerformance: "degraded_performance"
        case .partialOutage: "partial_outage"
        case .majorOutage: "major_outage"
        case .other(let value): value
        }
    }
}

extension Algolia.Monitoring.Incident {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case degradedPerformance
        case partialOutage
        case majorOutage
        case other(String)
    }
}
