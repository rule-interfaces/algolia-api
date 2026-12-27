public import Algolia_Personalization_Advanced_Types
public import Form

extension Algolia.Personalization.Advanced.Path.V2 {
    public struct Users: Sendable {
        package let contract: AlgoliaPersonalizationAdvancedContracts.API
    }
}

extension Algolia.Personalization.Advanced.Path.V2 {
    public var users: Algolia.Personalization.Advanced.Path.V2.Users { .init(contract: contract) }
}

extension Algolia.Personalization.Advanced.Path.V2.Users {
    public func list(
        startDate: String? = nil,
        endDate: String? = nil,
        indices: Algolia.Personalization.Advanced.Joined<String>? = nil,
        affinity: [String]? = nil,
        limit: Int64? = nil,
        nextPageToken: String? = nil,
        previousPageToken: String? = nil
    ) async throws(Algolia.Personalization.Advanced.Failure) -> AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Reply.List {
        try await self.contract.v2.users.list(
            AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Request.ListQuery(
                startDate: startDate,
                endDate: endDate,
                indices: indices,
                affinity: affinity,
                limit: limit,
                nextPageToken: nextPageToken,
                previousPageToken: previousPageToken
            )
        )
    }
}
