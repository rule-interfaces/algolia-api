public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1 {
    public struct Metric: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
        package let metric: String
    }
}

extension Algolia.Monitoring.Path.V1 {
    public func metric(_ metric: String) -> Algolia.Monitoring.Path.V1.Metric { .init(contract: contract, metric: metric) }
}
