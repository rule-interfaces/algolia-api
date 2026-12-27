public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1.Metric {
    public struct PeriodStep: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
        package let metric: String
        package let period: String
    }
}

extension Algolia.Monitoring.Path.V1.Metric {
    public func period(_ period: String) -> Algolia.Monitoring.Path.V1.Metric.PeriodStep { .init(contract: contract, metric: metric, period: period) }
}

extension Algolia.Monitoring.Path.V1.Metric.PeriodStep {
    public func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Infrastructure.Period.Reply.Get {
        try await self.contract.v1.infrastructure.period.get(metric: self.metric, period: self.period)
    }
}
