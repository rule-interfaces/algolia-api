public import Algolia_Personalization_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Personalization.Path.V1 {
    public struct UserToken: Sendable {
        package let contract: AlgoliaPersonalizationContracts.API
        package let userToken: String
    }
}

extension Algolia.Personalization.Path.V1 {
    public func userToken(_ userToken: String) -> Algolia.Personalization.Path.V1.UserToken { .init(contract: contract, userToken: userToken) }
}

extension Algolia.Personalization.Path.V1.UserToken {
    public func delete() async throws(Algolia.Personalization.Failure) -> AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.Delete {
        try await self.contract.v1.profiles.delete(userToken: self.userToken).body
    }

    public func deleteReply() async throws(Algolia.Personalization.Failure)
        -> HTTP.Reply.Message<AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.DeleteHeaders, AlgoliaPersonalizationContracts.API.V1.Profiles.Reply.Delete>
    {
        try await self.contract.v1.profiles.delete(userToken: self.userToken)
    }
}
