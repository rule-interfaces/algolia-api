public import Algolia_Monitoring_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaMonitoringContracts.API.V1.Inventory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Servers: Servers.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Inventory.Servers.Reply.Get
        }
    }
}

extension AlgoliaMonitoringContracts.API.V1.Inventory.Servers: HTTP.Interface {}

extension AlgoliaMonitoringContracts.API.V1.Inventory.Servers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/inventory/servers"
    }
}

extension AlgoliaMonitoringContracts.API.V1.Inventory.Servers {
    public enum Reply {}
}

extension AlgoliaMonitoringContracts.API.V1.Inventory.Servers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var inventory: [Algolia.Monitoring.Server]?

        public init(inventory: [Algolia.Monitoring.Server]? = nil) {
            self.inventory = inventory
        }
    }
}
