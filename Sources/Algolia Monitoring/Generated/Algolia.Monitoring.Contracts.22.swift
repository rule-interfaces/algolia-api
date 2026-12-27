public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1.Latency {
    public struct Item: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
        package let clusters: String
    }
}

extension Algolia.Monitoring.Path.V1.Latency {
    public func callAsFunction(_ clusters: String) -> Algolia.Monitoring.Path.V1.Latency.Item { .init(contract: contract, clusters: clusters) }
}

extension Algolia.Monitoring.Path.V1.Latency.Item {
    public func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Latency.Reply.Get { try await self.contract.v1.latency.get(clusters: self.clusters) }
}
