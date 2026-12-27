import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolCallAGUI: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Absent(Algolia.Agent.Studio.ToolCallAGUI.TypeValue.function)
        public let type: Algolia.Agent.Studio.ToolCallAGUI.TypeValue
        public var function: Algolia.Agent.Studio.FunctionCallAGUI
        @Named("encryptedValue")
        public var encryptedValue: String?

        public init(id: String, function: Algolia.Agent.Studio.FunctionCallAGUI, encryptedValue: String? = nil) {
            self.id = id
            self.function = function
            self.encryptedValue = encryptedValue
            self.type = .function
        }

        private init(id: String, type: Algolia.Agent.Studio.ToolCallAGUI.TypeValue, function: Algolia.Agent.Studio.FunctionCallAGUI, encryptedValue: String?) {
            self.id = id
            self.type = type
            self.function = function
            self.encryptedValue = encryptedValue
        }
    }
}

extension Algolia.Agent.Studio.ToolCallAGUI.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ToolCallAGUI {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
