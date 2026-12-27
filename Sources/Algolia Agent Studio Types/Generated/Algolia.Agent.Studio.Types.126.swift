import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningPartV5: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.ReasoningPartV5.TypeValue.reasoning)
        public let type: Algolia.Agent.Studio.ReasoningPartV5.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .reasoning
        }

        private init(type: Algolia.Agent.Studio.ReasoningPartV5.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension Algolia.Agent.Studio.ReasoningPartV5.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ReasoningPartV5 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}
