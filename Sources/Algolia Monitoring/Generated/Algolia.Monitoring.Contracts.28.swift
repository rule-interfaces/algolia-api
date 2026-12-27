public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1 {
    public struct Infrastructure: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
    }
}

extension Algolia.Monitoring.Path.V1 {
    public var infrastructure: Algolia.Monitoring.Path.V1.Infrastructure { .init(contract: contract) }
}
