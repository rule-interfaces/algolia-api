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
    public struct Latency: Latency.Interface, Sendable {
        public protocol Interface {
            func get(clusters: String) async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Latency: HTTP.Interface {}

extension AlgoliaMonitoringContracts.API.V1.Latency.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/latency"
        \.clusters
    }
}

extension AlgoliaMonitoringContracts.API.V1.Latency {
    public enum Reply {}
}

extension AlgoliaMonitoringContracts.API.V1.Latency.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var metrics: AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get.Metrics?

        public init(metrics: AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get.Metrics? = nil) {
            self.metrics = metrics
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get.Metrics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Latency: Hashable, Sendable, JSON.Coded {
        public var t: Int64?
        public var v: Int64?

        public init(t: Int64? = nil, v: Int64? = nil) {
            self.t = t
            self.v = v
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var latency: [String: [AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get.Metrics.Latency]]?

        public init(latency: [String: [AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get.Metrics.Latency]]? = nil) {
            self.latency = latency
        }
    }
}
