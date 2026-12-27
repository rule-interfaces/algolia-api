public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1 {
    public struct Latency: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
    }
}

extension Algolia.Monitoring.Path.V1 {
    public var latency: Algolia.Monitoring.Path.V1.Latency { .init(contract: contract) }
}
