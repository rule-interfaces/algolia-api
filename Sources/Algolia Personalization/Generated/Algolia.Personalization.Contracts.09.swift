public import Algolia_Personalization_Types

extension Algolia.Personalization.Path.V1 {
    public struct Profiles: Sendable {
        package let contract: AlgoliaPersonalizationContracts.API
    }
}

extension Algolia.Personalization.Path.V1 {
    public var profiles: Algolia.Personalization.Path.V1.Profiles { .init(contract: contract) }
}
