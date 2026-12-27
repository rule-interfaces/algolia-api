public import Algolia_Analytics_Types

extension Algolia.Analytics.Path.V2 {
    public struct Users: Sendable {
        package let contract: AlgoliaAnalyticsContracts.API
    }
}

extension Algolia.Analytics.Path.V2 {
    public var users: Algolia.Analytics.Path.V2.Users { .init(contract: contract) }
}
