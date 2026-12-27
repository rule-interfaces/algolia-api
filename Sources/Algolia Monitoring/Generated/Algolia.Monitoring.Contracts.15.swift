public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1 {
    public struct Status: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
    }
}

extension Algolia.Monitoring.Path.V1 {
    public var status: Algolia.Monitoring.Path.V1.Status { .init(contract: contract) }
}

extension Algolia.Monitoring.Path.V1.Status {
    public func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Status.Reply.Get { try await self.contract.v1.status.get() }
}
