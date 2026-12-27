import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningPartAGUI: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Agent.Studio.ReasoningPartAGUI.TypeValue
        public var content: String
        @Named("stepId")
        public var stepId: String?

        public init(content: String, stepId: String? = nil) {
            self.content = content
            self.stepId = stepId
            self.type = .thinking
        }

        private init(type: Algolia.Agent.Studio.ReasoningPartAGUI.TypeValue, content: String, stepId: String?) {
            self.type = type
            self.content = content
            self.stepId = stepId
        }
    }
}

extension Algolia.Agent.Studio.ReasoningPartAGUI.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ReasoningPartAGUI {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thinking
    }
}
