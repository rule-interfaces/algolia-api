public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaMonitoringContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var status: AlgoliaMonitoringContracts.API.V1.Status { get }
            var incidents: AlgoliaMonitoringContracts.API.V1.Incidents { get }
            var inventory: AlgoliaMonitoringContracts.API.V1.Inventory { get }
            var latency: AlgoliaMonitoringContracts.API.V1.Latency { get }
            var indexing: AlgoliaMonitoringContracts.API.V1.Indexing { get }
            var reachability: AlgoliaMonitoringContracts.API.V1.Reachability { get }
            var infrastructure: AlgoliaMonitoringContracts.API.V1.Infrastructure { get }
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1: HTTP.Interface {}
