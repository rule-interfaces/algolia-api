public import Algolia_Personalization_Advanced_Types

extension Algolia.Personalization.Advanced.Path.V2 {
    public struct User: Sendable {
        package let contract: AlgoliaPersonalizationAdvancedContracts.API
        package let userId: String
    }
}

extension Algolia.Personalization.Advanced.Path.V2 {
    public func user(_ userId: String) -> Algolia.Personalization.Advanced.Path.V2.User { .init(contract: contract, userId: userId) }
}

extension Algolia.Personalization.Advanced.Path.V2.User {
    public func get() async throws(Algolia.Personalization.Advanced.Failure) -> Algolia.Personalization.Advanced.User { try await self.contract.v2.users.get(userId: self.userId) }

    public func delete() async throws(Algolia.Personalization.Advanced.Failure) -> AlgoliaPersonalizationAdvancedContracts.API.V2.Users.Reply.Delete {
        try await self.contract.v2.users.delete(userId: self.userId)
    }
}
