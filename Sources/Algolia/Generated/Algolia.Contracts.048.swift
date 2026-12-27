public import Algolia_Types

extension Algolia {
    public struct Path: Sendable {
        package let contract: AlgoliaContracts.API

        public init(_ api: AlgoliaContracts.API) { contract = api }
    }
}
