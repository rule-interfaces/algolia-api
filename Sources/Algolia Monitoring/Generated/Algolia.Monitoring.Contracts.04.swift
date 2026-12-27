public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AlgoliaMonitoringContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inventory: Inventory.Interface, Sendable {
        public protocol Interface {
            var servers: AlgoliaMonitoringContracts.API.V1.Inventory.Servers { get }
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Inventory: HTTP.Interface {}
