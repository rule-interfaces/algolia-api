public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextPartAGUI: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Agent.Studio.TextPartAGUI.TypeValue
        public var content: String

        public init(content: String) {
            self.content = content
            self.type = .text
        }

        private init(type: Algolia.Agent.Studio.TextPartAGUI.TypeValue, content: String) {
            self.type = type
            self.content = content
        }
    }
}

extension Algolia.Agent.Studio.TextPartAGUI.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.TextPartAGUI {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
