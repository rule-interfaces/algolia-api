public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskResponse: Hashable, Sendable, JSON.Coded {
        public var output: JSON
        public var probabilities: JSON?

        public init(output: JSON, probabilities: JSON? = nil) {
            self.output = output
            self.probabilities = probabilities
        }
    }
}
