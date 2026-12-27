public import Algolia_Monitoring_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AlgoliaMonitoringContracts.API.V1.Reachability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Probes: Probes.Interface, Sendable {
        public protocol Interface {
            func get(clusters: String) async throws(Algolia.Monitoring.Failure) -> [String: [String: Bool]]
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Reachability.Probes: HTTP.Interface {}

extension AlgoliaMonitoringContracts.API.V1.Reachability.Probes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/reachability"
        \.clusters
        "probes"
    }
}
