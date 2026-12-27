public import Algolia_Insights_Types

extension Algolia.Insights.Path {
    public struct V1: Sendable {
        package let contract: AlgoliaInsightsContracts.API
    }
}

extension Algolia.Insights.Path {
    public var v1: Algolia.Insights.Path.V1 { .init(contract: contract) }
}
