public import Algolia_Personalization_Advanced_Types

extension Algolia.Personalization.Advanced.Path.V2 {
    public struct Config: Sendable {
        package let contract: AlgoliaPersonalizationAdvancedContracts.API
    }
}

extension Algolia.Personalization.Advanced.Path.V2 {
    public var config: Algolia.Personalization.Advanced.Path.V2.Config { .init(contract: contract) }
}

extension Algolia.Personalization.Advanced.Path.V2.Config {
    public func get() async throws(Algolia.Personalization.Advanced.Failure) -> Algolia.Personalization.Advanced.ConfigurationObject { try await self.contract.v2.config.get() }

    public func replace(
        indices: [AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.Indices],
        personalizationReRanking: AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace.PersonalizationReRanking,
        features: Algolia.Personalization.Advanced.Features
    ) async throws(Algolia.Personalization.Advanced.Failure) -> AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Reply.Replace {
        try await self.contract.v2.config.replace(
            AlgoliaPersonalizationAdvancedContracts.API.V2.Config.Request.Replace(indices: indices, personalizationReRanking: personalizationReRanking, features: features)
        )
    }
}
