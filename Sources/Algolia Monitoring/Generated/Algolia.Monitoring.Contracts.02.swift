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
    public struct Incidents: Incidents.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Incidents.Reply.Get
            func get(clusters: String) async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Incidents.Reply.GetClusters
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Incidents: HTTP.Interface {}

extension AlgoliaMonitoringContracts.API.V1.Incidents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/incidents"
    }
}

extension AlgoliaMonitoringContracts.API.V1.Incidents.GetClusters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/incidents"
        \.clusters
    }
}

extension AlgoliaMonitoringContracts.API.V1.Incidents {
    public enum Reply {}
}

extension AlgoliaMonitoringContracts.API.V1.Incidents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var incidents: [String: [AlgoliaMonitoringContracts.API.V1.Incidents.Reply.Get.Incidents]]?

        public init(incidents: [String: [AlgoliaMonitoringContracts.API.V1.Incidents.Reply.Get.Incidents]]? = nil) {
            self.incidents = incidents
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Incidents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetClusters: Hashable, Sendable, JSON.Coded {
        public var incidents: [String: [AlgoliaMonitoringContracts.API.V1.Incidents.Reply.GetClusters.Incidents]]?

        public init(incidents: [String: [AlgoliaMonitoringContracts.API.V1.Incidents.Reply.GetClusters.Incidents]]? = nil) {
            self.incidents = incidents
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Incidents.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Incidents: Hashable, Sendable, JSON.Coded {
        public var t: Int64?
        public var v: Algolia.Monitoring.Incident?

        public init(t: Int64? = nil, v: Algolia.Monitoring.Incident? = nil) {
            self.t = t
            self.v = v
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Incidents.Reply.GetClusters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Incidents: Hashable, Sendable, JSON.Coded {
        public var t: Int64?
        public var v: Algolia.Monitoring.Incident?

        public init(t: Int64? = nil, v: Algolia.Monitoring.Incident? = nil) {
            self.t = t
            self.v = v
        }
    }
}
