public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextPart: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Agent.Studio.TextPart.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: Algolia.Agent.Studio.TextPart.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension Algolia.Agent.Studio.TextPart.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.TextPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
