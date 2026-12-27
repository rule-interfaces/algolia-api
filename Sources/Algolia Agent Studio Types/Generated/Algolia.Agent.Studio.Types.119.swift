import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMessageMetadataAGUI: Hashable, Sendable, JSON.Coded {
        @Named("turnContext")
        public var turnContext: JSON?

        public init(turnContext: JSON? = nil) {
            self.turnContext = turnContext
        }
    }
}
