public import Algolia_Personalization_Types

extension Algolia.Personalization.Path.V1 {
    public struct Strategies: Sendable {
        package let contract: AlgoliaPersonalizationContracts.API
    }
}

extension Algolia.Personalization.Path.V1 {
    public var strategies: Algolia.Personalization.Path.V1.Strategies { .init(contract: contract) }
}
