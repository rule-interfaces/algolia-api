import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMessageMetadataV5: Hashable, Sendable, JSON.Coded {
        @Named("turnContext")
        public var turnContext: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(turnContext: JSON? = nil, additional: [String: JSON] = [:]) {
            self.turnContext = turnContext
            self.additional = additional
        }
    }
}
