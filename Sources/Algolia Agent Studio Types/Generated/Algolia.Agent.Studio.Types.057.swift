import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientToolsArgsSchema: Hashable, Sendable, JSON.Coded {
        @Absent(Algolia.Agent.Studio.ClientToolsArgsSchema.TypeValue.object)
        public let type: Algolia.Agent.Studio.ClientToolsArgsSchema.TypeValue
        public var properties: JSON?
        public var required: [String]?

        public init(properties: JSON? = nil, required: [String]? = nil) {
            self.properties = properties
            self.required = required
            self.type = .object
        }

        private init(type: Algolia.Agent.Studio.ClientToolsArgsSchema.TypeValue, properties: JSON?, required: [String]?) {
            self.type = type
            self.properties = properties
            self.required = required
        }
    }
}

extension Algolia.Agent.Studio.ClientToolsArgsSchema.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.ClientToolsArgsSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}
