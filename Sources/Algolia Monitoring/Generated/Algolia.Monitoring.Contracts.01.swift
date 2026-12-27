public import Algolia_Monitoring_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaMonitoringContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Status.Reply.Get
            func get(clusters: String) async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Status.Reply.GetClusters
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Status: HTTP.Interface {}

extension AlgoliaMonitoringContracts.API.V1.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/status"
    }
}

extension AlgoliaMonitoringContracts.API.V1.Status.GetClusters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/status"
        \.clusters
    }
}

extension AlgoliaMonitoringContracts.API.V1.Status {
    public enum Reply {}
}

extension AlgoliaMonitoringContracts.API.V1.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: [String: AlgoliaMonitoringContracts.API.V1.Status.Reply.Get.Status]?

        public init(status: [String: AlgoliaMonitoringContracts.API.V1.Status.Reply.Get.Status]? = nil) {
            self.status = status
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetClusters: Hashable, Sendable, JSON.Coded {
        public var status: [String: AlgoliaMonitoringContracts.API.V1.Status.Reply.GetClusters.Status]?

        public init(status: [String: AlgoliaMonitoringContracts.API.V1.Status.Reply.GetClusters.Status]? = nil) {
            self.status = status
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Status.Reply.Get.Status {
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

extension AlgoliaMonitoringContracts.API.V1.Status.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case degradedPerformance
        case partialOutage
        case majorOutage
        case other(String)
    }
}

extension AlgoliaMonitoringContracts.API.V1.Status.Reply.GetClusters.Status {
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

extension AlgoliaMonitoringContracts.API.V1.Status.Reply.GetClusters {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case degradedPerformance
        case partialOutage
        case majorOutage
        case other(String)
    }
}
