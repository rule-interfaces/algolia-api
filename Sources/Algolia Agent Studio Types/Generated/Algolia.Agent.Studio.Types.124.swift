import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolInvocationPartV4: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.ToolInvocationPartV4.TypeValue.toolInvocation)
        public let type: Algolia.Agent.Studio.ToolInvocationPartV4.TypeValue
        @Named("toolInvocation")
        public var toolInvocation: Algolia.Agent.Studio.ToolInvocationV4

        public init(toolInvocation: Algolia.Agent.Studio.ToolInvocationV4) {
            self.toolInvocation = toolInvocation
            self.type = .toolInvocation
        }

        private init(type: Algolia.Agent.Studio.ToolInvocationPartV4.TypeValue, toolInvocation: Algolia.Agent.Studio.ToolInvocationV4) {
            self.type = type
            self.toolInvocation = toolInvocation
        }
    }
}

extension Algolia.Agent.Studio.ToolInvocationPartV4.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ToolInvocationPartV4 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolInvocation = "tool-invocation"
    }
}
