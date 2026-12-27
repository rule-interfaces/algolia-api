public import Algolia_Agent_Studio_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AlgoliaAgentStudioContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserData: UserData.Interface, Sendable {
        public protocol Interface {
            func get(userToken: String) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.UserDataResponse
            func delete(userToken: String) async throws(Algolia.Agent.Studio.Failure)
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.UserData: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.UserData.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/user-data"
        \.userToken
    }
}

extension AlgoliaAgentStudioContracts.API.V1.UserData.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agent-studio/1/user-data"
        \.userToken
    }
}
