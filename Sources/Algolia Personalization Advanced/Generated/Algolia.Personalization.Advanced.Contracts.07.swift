public import Algolia_Personalization_Advanced_Types

extension Algolia.Personalization.Advanced {
    public struct Path: Sendable {
        package let contract: AlgoliaPersonalizationAdvancedContracts.API

        public init(_ api: AlgoliaPersonalizationAdvancedContracts.API) { contract = api }
    }
}
