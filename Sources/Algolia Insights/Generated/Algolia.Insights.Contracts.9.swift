public import Algolia_Insights_Types
public import HTTP
public import HTTP_Router_Reply

extension Algolia.Insights.Path.V1 {
    public struct UserToken: Sendable {
        package let contract: AlgoliaInsightsContracts.API
        package let userToken: String
    }
}

extension Algolia.Insights.Path.V1 {
    public func userToken(_ userToken: String) -> Algolia.Insights.Path.V1.UserToken { .init(contract: contract, userToken: userToken) }
}

extension Algolia.Insights.Path.V1.UserToken {
    public func delete() async throws(Algolia.Insights.Failure) { _ = try await self.contract.v1.usertokens.delete(userToken: self.userToken) }

    public func deleteReply() async throws(Algolia.Insights.Failure) -> HTTP.Reply.Message<AlgoliaInsightsContracts.API.V1.Usertokens.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.usertokens.delete(userToken: self.userToken)
    }
}
