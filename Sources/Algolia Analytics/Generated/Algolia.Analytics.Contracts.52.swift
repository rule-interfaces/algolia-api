public import Algolia_Analytics_Types

extension Algolia.Analytics.Path.V2 {
    public struct Clicks: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2 {
    public var clicks: Algolia.Analytics.Path.V2.Clicks { .init(contract: contract) }
}
