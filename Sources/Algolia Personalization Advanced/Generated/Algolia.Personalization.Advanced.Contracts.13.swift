public import Algolia_Personalization_Advanced_Types

extension Algolia.Personalization.Advanced.Path.V2.Realtime {
    public struct UserToken: Sendable {
        package let contract: AlgoliaPersonalizationAdvancedContracts.API
        package let userToken: String
    }
}

extension Algolia.Personalization.Advanced.Path.V2.Realtime {
    public func userToken(_ userToken: String) -> Algolia.Personalization.Advanced.Path.V2.Realtime.UserToken { .init(contract: contract, userToken: userToken) }
}

extension Algolia.Personalization.Advanced.Path.V2.Realtime.UserToken {
    public func get() async throws(Algolia.Personalization.Advanced.Failure) -> Algolia.Personalization.Advanced.RealtimeUser {
        try await self.contract.v2.realtime.users.get(userToken: self.userToken)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func compute() async throws(Algolia.Personalization.Advanced.Failure) -> AlgoliaPersonalizationAdvancedContracts.API.V2.Realtime.Users.Reply.Compute {
        try await self.contract.v2.realtime.users.compute(userToken: self.userToken)
    }
}
