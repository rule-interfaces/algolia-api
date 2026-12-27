public import Algolia_Insights_Types

extension Algolia.Insights {
    public struct Path: Sendable {
        package let contract: AlgoliaInsightsContracts.API

        public init(_ api: AlgoliaInsightsContracts.API) { contract = api }
    }
}
