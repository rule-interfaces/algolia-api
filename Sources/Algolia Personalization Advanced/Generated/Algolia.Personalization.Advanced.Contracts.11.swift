public import Algolia_Personalization_Advanced_Types

extension Algolia.Personalization.Advanced.Path.V2 {
    public struct Realtime: Sendable {
        package let contract: AlgoliaPersonalizationAdvancedContracts.API
    }
}

extension Algolia.Personalization.Advanced.Path.V2 {
    public var realtime: Algolia.Personalization.Advanced.Path.V2.Realtime { .init(contract: contract) }
}
