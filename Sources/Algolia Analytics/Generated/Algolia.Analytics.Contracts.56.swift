public import Algolia_Analytics_Types

extension Algolia.Analytics.Path.V2 {
    public struct Conversions: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2 {
    public var conversions: Algolia.Analytics.Path.V2.Conversions { .init(contract: contract) }
}
