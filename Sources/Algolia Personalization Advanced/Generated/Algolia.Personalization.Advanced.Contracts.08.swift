public import Algolia_Personalization_Advanced_Types

extension Algolia.Personalization.Advanced.Path {
    public struct V2: Sendable {
        package let contract: AlgoliaPersonalizationAdvancedContracts.API
    }
}

extension Algolia.Personalization.Advanced.Path {
    public var v2: Algolia.Personalization.Advanced.Path.V2 { .init(contract: contract) }
}
