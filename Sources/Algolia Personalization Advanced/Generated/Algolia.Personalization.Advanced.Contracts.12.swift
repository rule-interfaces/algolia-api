public import Algolia_Personalization_Advanced_Types

extension Algolia.Personalization.Advanced.Path.V2.Realtime {
    public struct Users: Sendable {
        package let contract: AlgoliaPersonalizationAdvancedContracts.API
    }
}

extension Algolia.Personalization.Advanced.Path.V2.Realtime {
    public var users: Algolia.Personalization.Advanced.Path.V2.Realtime.Users { .init(contract: contract) }
}
