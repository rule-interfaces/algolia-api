import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningPartV4: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.ReasoningPartV4.TypeValue.reasoning)
        public let type: Algolia.Agent.Studio.ReasoningPartV4.TypeValue
        public var reasoning: String

        public init(reasoning: String) {
            self.reasoning = reasoning
            self.type = .reasoning
        }

        private init(type: Algolia.Agent.Studio.ReasoningPartV4.TypeValue, reasoning: String) {
            self.type = type
            self.reasoning = reasoning
        }
    }
}

extension Algolia.Agent.Studio.ReasoningPartV4.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ReasoningPartV4 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}
