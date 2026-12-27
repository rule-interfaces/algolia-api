public import Algolia_Agent_Studio_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AlgoliaAgentStudioContracts.API.V1.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConversationUsage: ConversationUsage.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ConversationUsageResponse
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Configuration.ConversationUsage: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Configuration.ConversationUsage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/configuration/conversation-usage"
    }
}
