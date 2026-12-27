public import Algolia_Agent_Studio_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trim: Trim.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Request.Create) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ContextResponse
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/unstable/context/trim"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Request.Create.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Trim.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: Algolia.Agent.Studio.MessagesUnion
        @Named("keepLastMessages")
        public var keepLastMessages: Int64?
        @Named("maxTokensEstimate")
        public var maxTokensEstimate: Int64?
        @Named("dropToolParts")
        public var dropToolParts: Bool?

        public init(messages: Algolia.Agent.Studio.MessagesUnion, keepLastMessages: Int64? = nil, maxTokensEstimate: Int64? = nil, dropToolParts: Bool? = nil) {
            self.messages = messages
            self.keepLastMessages = keepLastMessages
            self.maxTokensEstimate = maxTokensEstimate
            self.dropToolParts = dropToolParts
        }
    }
}
