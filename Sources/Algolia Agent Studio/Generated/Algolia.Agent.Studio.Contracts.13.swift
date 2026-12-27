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
    public struct Compact: Compact.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Request.Create) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ContextResponse
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/unstable/context/compact"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Request.Create.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Unstable.Context.Compact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("providerID")
        public var providerId: String
        public var model: String
        public var messages: Algolia.Agent.Studio.MessagesUnion
        @Named("keepLastMessages")
        public var keepLastMessages: Int64?
        public var instructions: String?
        @Named("targetTokensEstimate")
        public var targetTokensEstimate: Int64?

        public init(providerId: String, model: String, messages: Algolia.Agent.Studio.MessagesUnion, keepLastMessages: Int64? = nil, instructions: String? = nil, targetTokensEstimate: Int64? = nil) {
            self.providerId = providerId
            self.model = model
            self.messages = messages
            self.keepLastMessages = keepLastMessages
            self.instructions = instructions
            self.targetTokensEstimate = targetTokensEstimate
        }
    }
}
