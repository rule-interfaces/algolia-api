public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1 {
    public struct Reachability: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
    }
}

extension Algolia.Monitoring.Path.V1 {
    public var reachability: Algolia.Monitoring.Path.V1.Reachability { .init(contract: contract) }
}
