import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextStats: Hashable, Sendable, JSON.Coded {
        @Named("messagesBefore")
        public var messagesBefore: Int64
        @Named("messagesAfter")
        public var messagesAfter: Int64
        @Named("tokensBeforeEstimate")
        public var tokensBeforeEstimate: Int64
        @Named("tokensAfterEstimate")
        public var tokensAfterEstimate: Int64
        @Named("messagesDropped")
        public var messagesDropped: Int64

        public init(messagesBefore: Int64, messagesAfter: Int64, tokensBeforeEstimate: Int64, tokensAfterEstimate: Int64, messagesDropped: Int64) {
            self.messagesBefore = messagesBefore
            self.messagesAfter = messagesAfter
            self.tokensBeforeEstimate = tokensBeforeEstimate
            self.tokensAfterEstimate = tokensAfterEstimate
            self.messagesDropped = messagesDropped
        }
    }
}
