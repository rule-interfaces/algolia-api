public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1.Reachability {
    public struct Item: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
        package let clusters: String
    }
}

extension Algolia.Monitoring.Path.V1.Reachability {
    public func callAsFunction(_ clusters: String) -> Algolia.Monitoring.Path.V1.Reachability.Item { .init(contract: contract, clusters: clusters) }
}
