public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaMonitoringContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: AlgoliaMonitoringContracts.API.V1 { get }
        }
    }
}

extension AlgoliaMonitoringContracts.API: HTTP.Interface {}
