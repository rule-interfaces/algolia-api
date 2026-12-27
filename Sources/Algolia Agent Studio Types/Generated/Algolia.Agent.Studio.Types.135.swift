public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolCallPartAGUI: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Algolia.Agent.Studio.ToolCallPartAGUI.TypeValue
        public var name: String
        public var arguments: String
        public var state: String
        public var output: JSON?
        public var approval: Algolia.Agent.Studio.ToolApprovalAGUI?

        public init(id: String, name: String, arguments: String, state: String, output: JSON? = nil, approval: Algolia.Agent.Studio.ToolApprovalAGUI? = nil) {
            self.id = id
            self.name = name
            self.arguments = arguments
            self.state = state
            self.output = output
            self.approval = approval
            self.type = .toolCall
        }

        private init(
            id: String,
            type: Algolia.Agent.Studio.ToolCallPartAGUI.TypeValue,
            name: String,
            arguments: String,
            state: String,
            output: JSON?,
            approval: Algolia.Agent.Studio.ToolApprovalAGUI?
        ) {
            self.id = id
            self.type = type
            self.name = name
            self.arguments = arguments
            self.state = state
            self.output = output
            self.approval = approval
        }
    }
}

extension Algolia.Agent.Studio.ToolCallPartAGUI.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ToolCallPartAGUI {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolCall = "tool-call"
    }
}
