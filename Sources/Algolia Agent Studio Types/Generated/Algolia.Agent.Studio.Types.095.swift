public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResultOutput: Hashable, Sendable, JSON.Coded {
        public var type: Algolia.Agent.Studio.ToolResultOutput.TypeValue
        public var value: JSON

        public init(type: Algolia.Agent.Studio.ToolResultOutput.TypeValue, value: JSON) {
            self.type = type
            self.value = value
        }
    }
}

extension Algolia.Agent.Studio.ToolResultOutput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "json": .json
            case "error-text": .errorText
            case "error-json": .errorJson
            case "content": .content
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .json: "json"
        case .errorText: "error-text"
        case .errorJson: "error-json"
        case .content: "content"
        case .other(let value): value
        }
    }
}

extension Algolia.Agent.Studio.ToolResultOutput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case json
        case errorText
        case errorJson
        case content
        case other(String)
    }
}
