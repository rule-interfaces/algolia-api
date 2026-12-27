public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1.Status {
    public struct Item: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
        package let clusters: String
    }
}

extension Algolia.Monitoring.Path.V1.Status {
    public func callAsFunction(_ clusters: String) -> Algolia.Monitoring.Path.V1.Status.Item { .init(contract: contract, clusters: clusters) }
}

extension Algolia.Monitoring.Path.V1.Status.Item {
    public func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Status.Reply.GetClusters { try await self.contract.v1.status.get(clusters: self.clusters) }
}
