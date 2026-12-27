public import JSON
public import JSON_Macros

extension Algolia.Agent.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartPart: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Agent.Studio.StartPart.TypeValue

        public init() {
            self.type = .start
        }

        private init(type: Algolia.Agent.Studio.StartPart.TypeValue) {
            self.type = type
        }
    }
}

extension Algolia.Agent.Studio.StartPart.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Agent.Studio.StartPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case start
    }
}
