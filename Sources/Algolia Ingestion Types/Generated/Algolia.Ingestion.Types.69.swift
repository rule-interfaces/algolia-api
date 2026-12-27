public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamingTrigger: Hashable, Sendable, JSON.Coded {
        public let type: Algolia.Ingestion.StreamingTrigger.TypeValue

        public init() {
            self.type = .streaming
        }

        private init(type: Algolia.Ingestion.StreamingTrigger.TypeValue) {
            self.type = type
        }
    }
}

extension Algolia.Ingestion.StreamingTrigger.TypeValue {
    public var description: String { rawValue }
}

extension Algolia.Ingestion.StreamingTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case streaming
    }
}
