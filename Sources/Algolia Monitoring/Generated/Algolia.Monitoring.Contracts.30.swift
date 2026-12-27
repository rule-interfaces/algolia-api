public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1.Metric {
    public struct Period: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
        package let metric: String
    }
}

extension Algolia.Monitoring.Path.V1.Metric {
    public var period: Algolia.Monitoring.Path.V1.Metric.Period { .init(contract: contract, metric: metric) }
}
