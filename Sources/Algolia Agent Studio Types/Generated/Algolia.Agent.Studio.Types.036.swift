import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AguiCompletionRequest: Hashable, Sendable, JSON.Coded {
        @Named("threadId")
        public var threadId: String
        @Named("runId")
        public var runId: String
        public var messages: [Algolia.Agent.Studio.ItemsUnionAguiCompletionRequest]
        @Named("parentRunId")
        public var parentRunId: String?
        @Named("forwardedProps")
        public var forwardedProps: Algolia.Agent.Studio.ForwardedProps?
        public var resume: [Algolia.Agent.Studio.AguiResume]?

        public init(
            threadId: String,
            runId: String,
            messages: [Algolia.Agent.Studio.ItemsUnionAguiCompletionRequest],
            parentRunId: String? = nil,
            forwardedProps: Algolia.Agent.Studio.ForwardedProps? = nil,
            resume: [Algolia.Agent.Studio.AguiResume]? = nil
        ) {
            self.threadId = threadId
            self.runId = runId
            self.messages = messages
            self.parentRunId = parentRunId
            self.forwardedProps = forwardedProps
            self.resume = resume
        }
    }
}
