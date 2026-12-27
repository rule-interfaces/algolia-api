public import Algolia_Agent_Studio_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaAgentStudioContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            var conversationUsage: AlgoliaAgentStudioContracts.API.V1.Configuration.ConversationUsage { get }
            func get() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ApplicationConfigResponse
            func update(_ request: AlgoliaAgentStudioContracts.API.V1.Configuration.Request.Update) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ApplicationConfigResponse
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Configuration: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/configuration"
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Configuration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agent-studio/1/configuration"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Configuration.Request.Update.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Configuration {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("maxRetentionDays")
        public var maxRetentionDays: Int64?

        public init(maxRetentionDays: Int64? = nil) {
            self.maxRetentionDays = maxRetentionDays
        }
    }
}
