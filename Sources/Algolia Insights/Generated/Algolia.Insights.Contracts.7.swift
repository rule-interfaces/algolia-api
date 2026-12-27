public import Algolia_Insights_Types

extension Algolia.Insights.Path.V1 {
    public struct Events: Sendable {
        package let contract: AlgoliaInsightsContracts.API
    }
}

extension Algolia.Insights.Path.V1 {
    public var events: Algolia.Insights.Path.V1.Events { .init(contract: contract) }
}

extension Algolia.Insights.Path.V1.Events {
    public func create(events: [Algolia.Insights.EventsItems]) async throws(Algolia.Insights.Failure) -> Algolia.Insights.EventsResponse {
        try await self.contract.v1.events.create(AlgoliaInsightsContracts.API.V1.Events.Request.Create(events: events))
    }
}
