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
    public struct Indexing: Indexing.Interface, Sendable {
        public protocol Interface {
            func get(clusters: String) async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Indexing.Reply.Get
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Indexing: HTTP.Interface {}

extension AlgoliaMonitoringContracts.API.V1.Indexing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/indexing"
        \.clusters
    }
}

extension AlgoliaMonitoringContracts.API.V1.Indexing {
    public enum Reply {}
}

extension AlgoliaMonitoringContracts.API.V1.Indexing.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var metrics: AlgoliaMonitoringContracts.API.V1.Indexing.Reply.Get.Metrics?

        public init(metrics: AlgoliaMonitoringContracts.API.V1.Indexing.Reply.Get.Metrics? = nil) {
            self.metrics = metrics
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Indexing.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var indexing: JSON?

        public init(indexing: JSON? = nil) {
            self.indexing = indexing
        }
    }
}
