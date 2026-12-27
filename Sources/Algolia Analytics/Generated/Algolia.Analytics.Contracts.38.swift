public import Algolia_Analytics_Types

extension Algolia.Analytics {
    public struct Path: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API

        public init(_ api: AlgoliaAnalyticsContracts.API) { contract = api }
    }
}
