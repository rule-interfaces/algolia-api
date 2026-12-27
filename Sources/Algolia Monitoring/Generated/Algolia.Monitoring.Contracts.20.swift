public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1.Inventory {
    public struct Servers: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
    }
}

extension Algolia.Monitoring.Path.V1.Inventory {
    public var servers: Algolia.Monitoring.Path.V1.Inventory.Servers { .init(contract: contract) }
}

extension Algolia.Monitoring.Path.V1.Inventory.Servers {
    public func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Inventory.Servers.Reply.Get { try await self.contract.v1.inventory.servers.get() }
}
