public import Algolia_Analytics_Types

extension Algolia.Analytics.Path {
    public struct V3: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path {
    public var v3: Algolia.Analytics.Path.V3 { .init(contract: contract) }
}
