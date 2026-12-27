public import Algolia_Personalization_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Personalization.Path.V1.Strategies {
    public struct Personalization: Sendable {
        package let contract: AlgoliaPersonalizationContracts.API
    }
}

extension Algolia.Personalization.Path.V1.Strategies {
    public var personalization: Algolia.Personalization.Path.V1.Strategies.Personalization { .init(contract: contract) }
}

extension Algolia.Personalization.Path.V1.Strategies.Personalization {
    public func get() async throws(Algolia.Personalization.Failure) -> Algolia.Personalization.PersonalizationStrategyParams { try await self.contract.v1.strategies.personalization.get().body }

    public func update(
        eventsScoring: [Algolia.Personalization.EventsScoring],
        facetsScoring: [Algolia.Personalization.FacetsScoring],
        personalizationImpact: Int64
    ) async throws(Algolia.Personalization.Failure) -> AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.Update {
        try await self.contract.v1.strategies.personalization.update(
            AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Request.Update(eventsScoring: eventsScoring, facetsScoring: facetsScoring, personalizationImpact: personalizationImpact)
        )
    }

    public func getReply() async throws(Algolia.Personalization.Failure)
        -> HTTP.Reply.Message<AlgoliaPersonalizationContracts.API.V1.Strategies.Personalization.Reply.GetHeaders, Algolia.Personalization.PersonalizationStrategyParams>
    {
        try await self.contract.v1.strategies.personalization.get()
    }
}
