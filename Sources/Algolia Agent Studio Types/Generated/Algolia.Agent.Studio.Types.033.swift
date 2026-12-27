public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnknownToolConfig: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Algolia.Agent.Studio.UnknownToolConfig.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(name: String, additional: [String: JSON] = [:]) {
            self.name = name
            self.additional = additional
            self.type = .unknown
        }

        private init(name: String, type: Algolia.Agent.Studio.UnknownToolConfig.TypeValue, additional: [String: JSON]) {
            self.name = name
            self.type = type
            self.additional = additional
        }
    }
}

extension Algolia.Agent.Studio.UnknownToolConfig.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.UnknownToolConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}
