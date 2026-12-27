public import Algolia_Analytics_Types

extension Algolia.Analytics.Path.V3 {
    public struct Patterns: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V3 {
    public var patterns: Algolia.Analytics.Path.V3.Patterns { .init(contract: contract) }
}
