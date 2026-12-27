public import Algolia_Personalization_Types

extension Algolia.Personalization.Path {
    public struct V1: Sendable {
        package let contract: AlgoliaPersonalizationContracts.API
    }
}

extension Algolia.Personalization.Path {
    public var v1: Algolia.Personalization.Path.V1 { .init(contract: contract) }
}
