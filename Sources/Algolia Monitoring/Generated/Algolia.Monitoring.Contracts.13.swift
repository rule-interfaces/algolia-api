public import Algolia_Monitoring_Types

extension Algolia.Monitoring {
    public struct Path: Sendable {
        package let contract: AlgoliaMonitoringContracts.API

        public init(_ api: AlgoliaMonitoringContracts.API) { contract = api }
    }
}
