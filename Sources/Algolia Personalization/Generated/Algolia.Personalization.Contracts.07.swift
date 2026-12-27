public import Algolia_Personalization_Types

extension Algolia.Personalization {
    public struct Path: Sendable {
        package let contract: AlgoliaPersonalizationContracts.API

        public init(_ api: AlgoliaPersonalizationContracts.API) { contract = api }
    }
}
