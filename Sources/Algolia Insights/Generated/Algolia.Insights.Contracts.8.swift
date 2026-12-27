public import Algolia_Insights_Types

extension Algolia.Insights.Path.V1 {
    public struct Usertokens: Sendable {
        package let contract: AlgoliaInsightsContracts.API
    }
}

extension Algolia.Insights.Path.V1 {
    public var usertokens: Algolia.Insights.Path.V1.Usertokens { .init(contract: contract) }
}
