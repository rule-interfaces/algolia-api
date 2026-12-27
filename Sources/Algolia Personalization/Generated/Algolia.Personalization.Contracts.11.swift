public import Algolia_Personalization_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Personalization.Path.V1.Profiles {
    public struct UserToken: Sendable {
        package let contract: AlgoliaPersonalizationContracts.API
        package let userToken: String
    }
}

extension Algolia.Personalization.Path.V1.Profiles {
    public func userToken(_ userToken: String) -> Algolia.Personalization.Path.V1.Profiles.UserToken { .init(contract: contract, userToken: userToken) }
}

extension Algolia.Personalization.Path.V1.Profiles.UserToken {
    public func get() async throws(Algolia.Personalization.Failure) -> AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.Get {
        try await self.contract.v1.profiles.personalization.get(userToken: self.userToken).body
    }

    public func getReply() async throws(Algolia.Personalization.Failure)
        -> HTTP.Reply.Message<AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.GetHeaders, AlgoliaPersonalizationContracts.API.V1.Profiles.Personalization.Reply.Get>
    {
        try await self.contract.v1.profiles.personalization.get(userToken: self.userToken)
    }
}
