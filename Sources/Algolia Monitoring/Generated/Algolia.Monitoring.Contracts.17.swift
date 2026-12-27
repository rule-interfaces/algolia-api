public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1 {
    public struct Incidents: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
    }
}

extension Algolia.Monitoring.Path.V1 {
    public var incidents: Algolia.Monitoring.Path.V1.Incidents { .init(contract: contract) }
}

extension Algolia.Monitoring.Path.V1.Incidents {
    public func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Incidents.Reply.Get { try await self.contract.v1.incidents.get() }
}
