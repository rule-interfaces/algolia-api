public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1 {
    public struct Inventory: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
    }
}

extension Algolia.Monitoring.Path.V1 {
    public var inventory: Algolia.Monitoring.Path.V1.Inventory { .init(contract: contract) }
}
