public import Algolia_Analytics_Types

extension Algolia.Analytics.Path {
    public struct V2: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path {
    public var v2: Algolia.Analytics.Path.V2 { .init(contract: contract) }
}
