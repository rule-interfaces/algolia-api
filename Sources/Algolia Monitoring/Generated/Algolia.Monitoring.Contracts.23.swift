public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1 {
    public struct Indexing: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
    }
}

extension Algolia.Monitoring.Path.V1 {
    public var indexing: Algolia.Monitoring.Path.V1.Indexing { .init(contract: contract) }
}
