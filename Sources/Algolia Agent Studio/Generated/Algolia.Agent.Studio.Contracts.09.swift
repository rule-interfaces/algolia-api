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
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AlgoliaAgentStudioContracts.API.V1.Feedback.Request.Create) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.FeedbackResponse
            func update(_ request: AlgoliaAgentStudioContracts.API.V1.Feedback.Request.Update) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.FeedbackResponse
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Feedback: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Feedback.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/feedback"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Feedback.Request.Create.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Feedback.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agent-studio/1/feedback"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Feedback.Request.Update.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Feedback {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: String
        @Named("agentId")
        public var agentId: String
        public var vote: Int64
        public var tags: [String]?
        public var notes: String?

        public init(messageId: String, agentId: String, vote: Int64, tags: [String]? = nil, notes: String? = nil) {
            self.messageId = messageId
            self.agentId = agentId
            self.vote = vote
            self.tags = tags
            self.notes = notes
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: String
        @Named("agentId")
        public var agentId: String
        public var vote: Int64?
        public var tags: [String]?
        public var notes: String?

        public init(messageId: String, agentId: String, vote: Int64? = nil, tags: [String]? = nil, notes: String? = nil) {
            self.messageId = messageId
            self.agentId = agentId
            self.vote = vote
            self.tags = tags
            self.notes = notes
        }
    }
}
