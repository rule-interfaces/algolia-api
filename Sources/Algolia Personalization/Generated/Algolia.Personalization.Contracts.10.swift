public import Algolia_Personalization_Types

extension Algolia.Personalization.Path.V1.Profiles {
    public struct Personalization: Sendable {
        package let contract: AlgoliaPersonalizationContracts.API
    }
}

extension Algolia.Personalization.Path.V1.Profiles {
    public var personalization: Algolia.Personalization.Path.V1.Profiles.Personalization { .init(contract: contract) }
}
