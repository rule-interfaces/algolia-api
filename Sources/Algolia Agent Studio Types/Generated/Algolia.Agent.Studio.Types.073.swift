public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Episode: Hashable, Sendable, JSON.Coded {
        public var observation: String
        public var thoughts: String
        public var action: String
        public var result: String

        public init(observation: String, thoughts: String, action: String, result: String) {
            self.observation = observation
            self.thoughts = thoughts
            self.action = action
            self.result = result
        }
    }
}
