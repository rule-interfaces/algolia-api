public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path {
    public struct V1: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
    }
}

extension Algolia.Monitoring.Path {
    public var v1: Algolia.Monitoring.Path.V1 { .init(contract: contract) }
}
