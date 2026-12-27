public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaMonitoringContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reachability: Reachability.Interface, Sendable {
        public protocol Interface {
            var probes: AlgoliaMonitoringContracts.API.V1.Reachability.Probes { get }
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Reachability: HTTP.Interface {}
