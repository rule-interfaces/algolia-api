public import Algolia_Agent_Studio_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AlgoliaAgentStudioContracts.API.V1.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Algolia.Agent.Studio.Failure) -> [String: [String]]
            func list(providerId: String) async throws(Algolia.Agent.Studio.Failure) -> [String]
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Models: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/providers/models"
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Providers.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/providers"
        \.providerId
        "models"
    }
}
